#pragma once

#include <QHash>
#include <QRegularExpression>
#include <QSize>
#include <QSizeF>
#include <QSyntaxHighlighter>
#include <QTextBlockUserData>
#include <QTextCharFormat>
#include <QTextCursor>

// Set on a block that shows an image instead of its "![alt](path)" text.
// Backend reads it to place the picture over the room the block makes for it.
class ImageBlockData : public QTextBlockUserData {
public:
    ImageBlockData(const QString &path, const QSizeF &size) : path(path), size(size) {}
    QString path;
    QSizeF size;
};

class MarkdownHighlighter : public QSyntaxHighlighter {
    Q_OBJECT

public:
    explicit MarkdownHighlighter(QTextDocument *document);

    void setTheme(bool darkMode, const QString &background, const QString &foreground,
                  const QString &accent, const QString &codeBackground);
    void setSearch(const QString &query, int currentMatchStart);
    void clearCurrentMatch();
    void setCaret(int position);
    void refreshFont();
    // Where relative image paths start from (the open file's folder), and the
    // widest an image may be drawn. Rehighlights when either changes.
    void setImageContext(const QString &baseDir, qreal maxWidth);

    // The destination of a line that is only an image, "![alt](path)", or an
    // empty string. Angle brackets are dropped and %20-style escapes decoded.
    static QString imageDestination(const QString &text);
    // An absolute local path for an image destination, or empty when it can't
    // be shown (a web address, or a relative path with no folder to start from).
    static QString resolveImagePath(const QString &destination, const QString &baseDir);

    struct Span {
        int start;
        int length;
    };

    enum class InlineKind { Bold, Italic, Strikethrough, Link };

    // Carried from block to block so a fenced run of code knows it is inside
    // one. Stored on the block, which is where Backend reads it.
    // Inside a fence the state is InsideFence plus twice the fence characters
    // past three that opened it, plus one for tildes, since only a fence of the
    // same character at least that long closes it.
    enum BlockState { Prose = 0, InsideFence = 1 };

    struct InlineMarkup {
        InlineKind kind;
        Span content;
        Span markers[2];
        Span destination{};
    };

    // Single source of truth for inline markdown spans: the highlighter uses it
    // to style content and hide markers, and Backend to find what the caret
    // sits in.
    static QList<InlineMarkup> inlineMarkup(const QString &text);
    static QString linkUrlAt(const QString &text, int position);

    // Inline code spans, backticks included.
    static QList<Span> codeSpans(const QString &text);
    static int openingFenceLength(const QString &text);
    static bool isThematicBreak(const QString &text);
    static bool closesFence(const QString &text, int openingLength,
                            QChar marker = QLatin1Char('`'));

    // Where query occurs in text, ignoring case and, for the query's plain
    // Latin and Greek letters, diacritics: "tara" finds "țară". An accented
    // letter in the query matches only itself, though ş and ș, ţ and ț count
    // as one. Folding keeps one UTF-16 unit per unit, so offsets and lengths
    // are the text's own.
    static QList<int> findMatches(const QString &text, const QString &query);

protected:
    void highlightBlock(const QString &text) override;

private:
    struct SearchPattern {
        QString foldedQuery;
        QList<std::pair<qsizetype, QChar>> exact;
        qsizetype length = 0;
    };

    static SearchPattern buildSearchPattern(const QString &query);
    static QList<int> findMatches(const QString &text, const SearchPattern &pattern);
    static QList<InlineMarkup> inlineMarkup(const QString &text, const QList<Span> &code);

    void rebuildFormats();
    void rehighlightAll();
    void highlightMarkers(const QString &text);
    void highlightInline(const QString &text);
    void highlightSearch(const QString &text);
    bool highlightImage(const QString &text);
    QSize imageSize(const QString &path);

    bool m_darkMode = true;
    QString m_customBackground;
    QString m_customForeground;
    QString m_customAccent;
    QString m_customCodeBackground;
    QTextCharFormat m_markerFormat;
    QTextCharFormat m_hiddenMarkerFormat;
    QTextCharFormat m_headingFormat;
    QTextCharFormat m_boldFormat;
    QTextCharFormat m_italicFormat;
    QTextCharFormat m_codeFormat;
    QTextCharFormat m_fenceFormat;
    QTextCharFormat m_quoteFormat;
    QTextCharFormat m_linkFormat;
    QString m_searchQuery;
    SearchPattern m_searchPattern;
    int m_currentMatchStart = -1;
    // Moves with edits, so it still finds the block the current match was
    // painted in after text above it changes.
    QTextCursor m_currentMatch;
    // The markers of whatever markup the caret is in or against are shown,
    // so they can be seen and edited.
    QTextCursor m_caret;
    QTextCharFormat m_searchFormat;
    QString m_imageBaseDir;
    qreal m_imageMaxWidth = 640;
    QHash<QString, QSize> m_imageSizes;
    QTextCharFormat m_currentSearchFormat;
};

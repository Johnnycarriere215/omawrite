#pragma once

#include <QObject>

// The Windows build uses the WorkspaceOS / Geometry Dash palette, so the
// application is intentionally dark regardless of the system color scheme.
class SystemTheme : public QObject {
    Q_OBJECT

public:
    explicit SystemTheme(QObject *parent = nullptr);

    bool darkMode() const { return true; }
    qreal textScale() const { return 1.0; }

signals:
    void darkModeChanged(bool darkMode);
    void textScaleChanged(qreal textScale);

public slots:
    void refresh();
};

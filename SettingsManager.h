#ifndef SETTINGSMANAGER_H
#define SETTINGSMANAGER_H

#include <QSettings>
#include <QVariant>
#include <QString>
#include <QGuiApplication>
#include <QScreen>
#include <QWidget>

/**
 * Singleton utility class for managing application settings.
 * Eliminates code duplication across MainWindow, RelationDialog, and SettingsDialog.
 */
class SettingsManager
{
public:
    // Get singleton instance
    static SettingsManager& instance() {
        static SettingsManager instance;
        return instance;
    }

    // Load a setting value
    QVariant loadSetting(const QString& key, const QString& appGroup = "stratreader") {
        QSettings settings("QTinman", appGroup);
        settings.beginGroup(appGroup);
        QVariant value = settings.value(key);
        settings.endGroup();
        return value;
    }

    // Save a setting value
    void saveSetting(const QString& key, const QVariant& value, const QString& appGroup = "stratreader") {
        QSettings settings("QTinman", appGroup);
        settings.beginGroup(appGroup);
        settings.setValue(key, value);
        settings.endGroup();
    }

    // Put a window where it was saved under `key`, unless nothing is saved yet
    // (a first start, where an empty rectangle opened it as a sliver) or the
    // saved place is too small or on no connected screen: then `fallback`,
    // centred on the primary screen.
    void restoreGeometry(QWidget *w, const QString& key, const QSize& fallback) {
        const QRect saved = loadSetting(key).toRect();
        const QScreen *screen = saved.isValid() ? QGuiApplication::screenAt(saved.center()) : nullptr;
        if (screen && saved.width() >= 300 && saved.height() >= 200) {
            w->setGeometry(saved);
            return;
        }
        const QRect avail = QGuiApplication::primaryScreen()->availableGeometry();
        const QSize size(qMin(fallback.width(), avail.width() - 40), qMin(fallback.height(), avail.height() - 40));
        w->resize(size);
        w->move(avail.center() - QPoint(size.width() / 2, size.height() / 2));
    }

    // Prevent copying
    SettingsManager(const SettingsManager&) = delete;
    SettingsManager& operator=(const SettingsManager&) = delete;

private:
    SettingsManager() {}
};

#endif // SETTINGSMANAGER_H

# freqStratStat
The program reads your freqUI api and dislplays all strategies in a table from the freqTrade db and shows performance.

# ![Welcome screen](https://github.com/QTinman/freqStratStat/blob/master/screenshot-1.png)

# ![Settings](https://github.com/QTinman/freqStratStat/blob/master/settingswindow.png)


// Enable "enable_openapi": true, in apiserver config.json
// Go to http://127.0.0.1:8080/docs/ or your address:port you will find the get api key there after login and executing a command there.


## Install

Windows and Linux (Fedora) packages are on the [releases page](https://github.com/QTinman/freqStratStat/releases).

On Linux, `sudo cmake --install build` puts the program in the application menu
with its icon. `packaging/build-rpm.sh` does all of it for Fedora - build, then
wrap the program, menu entry and icons in `freqStratStat-<version>-<release>.<dist>.x86_64.rpm`
(needs `qt6-qtbase-devel cmake gcc-c++ rpm-build`). Install that with `sudo dnf install`,
which brings in Qt from Fedora's own packages. The settings are kept in
`~/.config/QTinman/stratreader.conf`, and updating or removing the package leaves them as they are.

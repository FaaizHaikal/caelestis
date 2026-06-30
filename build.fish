#!/usr/bin/env fish

sudo rm -rf ~/.config/quickshell/caelestia/build/
sudo rm -rf /usr/lib/qt6/qml/Caelestia

cmake -B build -G Ninja -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_PREFIX=/ -DINSTALL_QSCONFDIR=$HOME/.config/quickshell/caelestia && \
      cmake --build build && \
      sudo cmake --install build

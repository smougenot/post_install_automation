if [ -d $HOME/.cargo/bin ]; then
  PATH=${PATH}:$HOME/.cargo/bin
  export PATH
fi

if [ -d /work/tools/play/ ]; then
  PATH=${PATH}:/work/tools/play
  export PATH
fi

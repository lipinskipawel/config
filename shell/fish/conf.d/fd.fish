if status is-interactive
  switch (uname)
    case Darwin
      if not command -q fd
        echo "Please install fd"
        echo "brew install fd"
        echo ""
      end
    case Linux
      if command -q fd
        # Arch, Fedora and others ship the binary as fd
      else if command -q fdfind
        # Debian/Ubuntu ship the binary as fdfind
        mkdir -p $HOME/.local/bin
        ln -sfn (command -v fdfind) $HOME/.local/bin/fd
        echo "Linked fd -> "(command -v fdfind)
      else
        echo "Please install fd"
      end
  end
end

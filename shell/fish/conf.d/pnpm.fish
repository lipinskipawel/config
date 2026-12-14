if status is-interactive
  switch (uname)
    case Darwin
      set -f PNPM_DEFAULT_HOME $HOME/Library/pnpm
      set -f PNPM_INSTALL "brew install pnpm"
    case Linux
      set -f PNPM_DEFAULT_HOME $HOME/.local/share/pnpm
      set -f PNPM_INSTALL "curl -fsSL https://get.pnpm.io/install.sh | sh -"
  end

  if test -d "$PNPM_DEFAULT_HOME"; or command -q pnpm
    if not set -q PNPM_HOME
      set -Ux PNPM_HOME $PNPM_DEFAULT_HOME
    end
    fish_add_path "$PNPM_HOME/bin"
  else
    echo "Please install pnpm"
    echo $PNPM_INSTALL
    echo ""
  end
end

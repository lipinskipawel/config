function jdk
  if test (count $argv) = 0
    echo "Use jls to find installed java versions"
    echo "Provide name of java version from jls output"
    echo ""
    echo "Example: jdk openjdk-17"
    return 1
  end
  if not test -d $HOME/.jdks/$argv[1]
    echo "Directory does not exists: $HOME/.jdks/$argv[1]"
    return 1
  end

  set --local TARGET_JDK_BIN $HOME/.jdks/$argv[1]/bin
  set --local LINK_DIR $HOME/.local/bin/jdk

  # the directory holds only jdk links, start clean so no binaries from a previous jdk stay behind
  rm -rf $LINK_DIR
  mkdir -p $LINK_DIR

  for binaries in (ls -N $TARGET_JDK_BIN)
    ln -s $TARGET_JDK_BIN/$binaries $LINK_DIR/$binaries
  end
  java -version
end

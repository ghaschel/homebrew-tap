# homebrew-tap
Homebrew formulae for Ghaschel projects

## Open UHARC

Native Rust successor to `muharc`, available for Apple Silicon macOS. The formula
installs the compiled `uharc` executable from the matching
[GitHub Release](https://github.com/ghaschel/open-uharc/releases) and verifies its
SHA-256. No Rust compiler, Wibo or Rosetta is needed.

```sh
brew install ghaschel/tap/open-uharc
brew test ghaschel/tap/open-uharc
uharc a -m3 -r archive.uha input-directory
uharc t archive.uha
uharc x -toutput-directory archive.uha
```

The executable declares macOS 11 as its deployment minimum; this release was
tested on macOS 27.2.1 ARM64. Updates are built, audited and tested locally while
Open UHARC GitHub Actions remains disabled.

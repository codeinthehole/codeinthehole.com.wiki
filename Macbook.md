# OSX applications to install

This is a guide to setting up a new Macbook.

Steps

1. Sign into Dropbox (via Safari). This requires also signing into PassPack and 
   Gmail to handle the chain of 2-factor auth.

2. Install Xcode from App store and accept user agreement (this is required for
   Homebrew to compile stuff). Also install Xcode command-line tools:

       $ xcode-select --install

3. Download the `bootstrap.sh` script from Dropbox and run it. This will install
   a load of stuff from Homebrew

4. Sign into Dropbox and let it sync everything locally (takes a while).

5. Run the dotfiles installation script

6. Manually install missing apps (see below)

7. Configure apps (see below)


## Missing apps 

Some apps can't be installed with Cask:

- Colluquy
- Sequel Pro
- Java (see http://support.apple.com/kb/DL1572?viewlocale=en_US)
- Skitch
- Twitter


## To configure

- iMessages: add Gmail account
- iTerm (ensure terminal is 256 color / ensure option key is meta / ensure colours
  are visible on light background)


## Gems

Run:

    sudo gem update --system
    sudo gem install jekyll

## Relevant articles

- http://lapwinglabs.com/blog/hacker-guide-to-setting-up-your-mac
- https://news.ycombinator.com/item?id=8402079
- http://notes.jerzygangi.com/the-best-pgp-tutorial-for-mac-os-x-ever/

# OSX applications to install

This is a guide to setting up a new Macbook.

Steps

1. Sign into Dropbox (via Safari). This requires also signing into PassPack and 
   Gmail to handle the chain of 2-factor auth.

2. Install Xcode from App store and accept user agreement (this is required for
   Homebrew to compile stuff).

3. Download the bootstrap script and run it.

4. Sign into Dropbox and let it sync everything locally (takes a while).

5. Run the dotfiles installation script

6. Manually install missing apps

7. Configure apps


## Missing apps 

Some apps can't be installed with Cask:

- Colluquy
- VLC
- Sequel Pro
- Java (see http://support.apple.com/kb/DL1572?viewlocale=en_US)
- Skitch
- Twitter

## Gems

Run:

    sudo gem update --system
    sudo gem install jekyll

## NPM

Run:

    sudo npm install marked -g  # For generating Github-flavour markdown

## To configure

- iMessages (Jabber)
- Chrome/Firefox plugins (see below)
- iTerm (ensure terminal is 256 color / ensure option key is meta / ensure colours
  are visible on light background)

## Relevant articles

- http://lapwinglabs.com/blog/hacker-guide-to-setting-up-your-mac
- https://news.ycombinator.com/item?id=8402079
- http://notes.jerzygangi.com/the-best-pgp-tutorial-for-mac-os-x-ever/

## Chrome extensions

- Adblock
- Awesome screenshot
- Boomerang
- ColumnCopy
- Form filler
- Github improved
- Google docs
- hangouts
- JSONView
- Octotree
- Rapportive
- Readability
- Tweetdeck
- User-agent switcher
- Vimium
- Web developer
- XML Tree

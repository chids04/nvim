## install

git clone <repo-url> ~/.config/nvim
nvim   # lazy.nvim bootstraps; plugins + Mason servers + parsers install
```

## keep machines in sync

```sh
# after changing config or running `:Lazy update` (which rewrites lazy-lock.json):
cd ~/.config/nvim
git add -A
git commit -m "update config"
git push

# on other machine
cd ~/.config/nvim
git pull
nvim   
```

## track plugin upgrades deliberately

dont auto-update. run `:Lazy update`  then commit the new `lazy-lock.json`. `git revert` on fuck up.

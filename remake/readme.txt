コマンド
sudo apt install -y zsh git curl
chsh -s "$(wich zsh)"
認証失敗する
which zsh
結果:/usr/bin/zshのような感じならOK
cat /etc/shells

結果に/usr/bin/zshがないとき{
echo /usr/bin/zsh | sudo tee -a /etc/shells
}

sudo usermod -s /usr/bin/zsh "$USER"
getent passwd "$USER"
結果の最後の項目が/usr/bin/zshならOK
ターミナルを開き直す

user/bin/zshに変更できなかった場合{
echo "USER=$USER"
whoami
which zsh
cat /etc/shells
getent passwd "$USER"
これを全部実行して送って。
}

sudo apt install -y zsh-autosuggestions zsh-syntax-highlighting
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
source ~/.zshrc

エラーが出た場合{
ログが
-bash:  ! ${+ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE} : 誤った代入です
-bash:  ! ${+ZSH_AUTOSUGGEST_ORIGINAL_WIDGET_PREFIX} : 誤った代入です
-bash:  ! ${+ZSH_AUTOSUGGEST_STRATEGY} : 誤った代入です
-bash:  ! ${+ZSH_AUTOSUGGEST_CLEAR_WIDGETS} : 誤った代入です
-bash:  ! ${+ZSH_AUTOSUGGEST_ACCEPT_WIDGETS} : 誤った代入です
-bash:  ! ${+ZSH_AUTOSUGGEST_EXECUTE_WIDGETS} : 誤った代入です
-bash:  ! ${+ZSH_AUTOSUGGEST_PARTIAL_ACCEPT_WIDGETS} : 誤った代入です
-bash:  ! ${+ZSH_AUTOSUGGEST_IGNORE_WIDGETS} : 誤った代入です
-bash:  ! ${+ZSH_AUTOSUGGEST_COMPLETIONS_PTY_NAME} : 誤った代入です
-bash: /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh: 行 95: 予期しないトークン `(' 周辺に構文エラーがあります
-bash: /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh: 行 95: `         user:_zsh_autosuggest_(bound|orig)_*)'

こんな感じなら{
echo $0を実行
結果が-bashのとき{
zsh
source ~/.zshrc
}
}
}
エラーが出なければOK

nano ~/.bashrc

出てきたテキストエリアに
source /usr/share/zsh-autosuggestions/zsh-autosuggestions.zsh
source /usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
がないことを確認する(あったら消す)

！！！！！！！
！覚えること！
！！！！！！！
~nano出でてきたテキストエリアの操作方法~
保存 ctrl+o → Enter
閉じる ctrl+x
基本的にこれから閉じるときは保存→閉じるをすること。

ターミナルを開き直す
echo $0
結果が-zshなら成功

エラーが出た場合(”そのようなファイルやディレクトリはありません”のとき){
touch ~/.zshrc
}

nano ~/.zshrc
https://github.com/novelstar354/terminal/blob/main/remake/.zshrc
このコードを全部貼り付けて保存して閉じる

zsh
source ~/.zshrc
echo $ZSH_VERSION
このときバージョンが出たら成功

エラーが出た場合("そのようなファイルはディレクトリはない"のとき){
sudo apt update
sudo apt install --reinstall zsh-syntax-highlighting zsh-autosuggestions
ls -l /usr/share/zsh-syntax-highlighting/
このときzsh-syntax-highlighting.zshが表示されれば成功
}

source /.zshrc
エラーが出なければ成功
エラーが出た場合{
dpkg -L zsh-syntax-highlighting | grep '\.zsh$'
見つからない場合{
sudo apt update
sudo apt install --reinstall zsh-syntax-highlighting
find /usr/share -name 'zsh-syntax-highlighting.zsh' 2>/dev/null
結果が/usr/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zshなら{
exec zshecho $ZSH_VERSION
入力するだけ→sudo apt update
色分けされたら成功
}
source ~/.zshrc
}
}

exec zsh

myuser
sysinfo
sleep 3
結果に実行時間が表示されたら成功

mkdir -p ~/.zsh/commands
mkdir -p ~/.zsh/functions

nano ~/.zsh/commands/system.zsh
https://github.com/novelstar354/terminal/blob/main/remake/commands/system.zsh
このコードを貼り付けて保存して閉じる
nano ~/.zsh/commands/utility.zsh
https://github.com/novelstar354/terminal/blob/main/remake/commands/utility.zsh
このコードを貼り付けて保存して閉じる
nano ~/.zsh/commands/git.zsh
https://github.com/novelstar354/terminal/blob/main/remake/commands/git.zsh
このコードを貼り付けて保存して閉じる
nano ~/.zsh/functions/command-help.zsh

zsh -n ~/.zshrc
何も表示されなければOK
cp ~/.zshrc ~/.zshrc.backup
exec zsh
help

※ここから変更して壊れた場合
cp ~/.zshrc.backup ~/.zshrc
これを実行すると直すことができるかも

こんな感じで。
使い方はある程度helpでわかる
構文とかはhelp_advancedでわかる
tor-browserはtで開ける

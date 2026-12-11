
# ==========================================
# ★ STAR TERMINAL HELP SYSTEM
# ==========================================

help() {
    local cmd="$1"

    # --------------------------------------
    # ALL COMMANDS
    # --------------------------------------

    if [[ -z "$cmd" ]]; then
        print -P "%F{cyan}  STAR TERMINAL COMMAND LIST%f"
        print -P "%F{cyan}========================================%f"

        print -P "\n%F{yellow}DASHBOARD%f"
        echo "  stardash"

        print -P "\n%F{yellow}NETWORK%f"
        echo "  siteip"
        echo "  dns"
        echo "  pingtest"
        echo "  netinfo"
        echo "  trace"
        echo "  myip"

        print -P "\n%F{yellow}DEVELOPER%f"
        echo "  cppbuild"
        echo "  cprun"
        echo "  mkcpp"
        echo "  py"
                echo "  js"

        print -P "\n%F{yellow}HISTORY%f"
        echo "  histlast"
        echo "  histfind"
        echo "  histcount"
        echo "  histfile"
        echo "  histsearch"

        print -P "\n%F{yellow}SYSTEM%f"
        echo "  sysinfo"
        echo "  memory"
        echo "  disk"
        echo "  processes"
        echo "  monitor"
        echo "  uptime"
        echo "  update"
        echo "  cleanup"

        print -P "\n%F{yellow}TERMINAL%f"
        echo "  help"
        echo "  help_advanced"
        echo "  reload"
        echo "  cls"
        echo "  ll"
        echo "  la"
        echo "  l"
        echo "  home"

        print -P "\n%F{cyan}========================================%f"
        echo "Usage: help <command>"
        echo "       help syntax"
                return 0
    fi

    # --------------------------------------
    # SYNTAX GUIDE
    # --------------------------------------

    if [[ "$cmd" == "syntax" ]]; then
        print -P "%F{cyan}  STAR TERMINAL SYNTAX GUIDE%f"
        echo ""
        echo "Syntax symbols:"
        echo ""
        echo "  <name>       Required argument"
        echo "  [name]       Optional argument"
        echo "  ...          Multiple arguments"
        echo "  |            Alternative choices"
        echo "  command      Command name"
        echo ""
        echo "Examples:"
        echo "  cprun <file.cpp>"
        echo "  cprun <file.cpp> [arguments]"
        echo "  siteip <domain>"
        echo "  mkcpp <filename>"
        echo ""
        echo "Example commands:"
        echo "  cprun main.cpp"
        echo "  cprun main.cpp hello"
        echo "  siteip google.com"
        return 0
    fi

    # --------------------------------------
       # COMMAND DETAILS
    # --------------------------------------

    print -P "%F{cyan}  STAR TERMINAL HELP: $cmd%f"
    echo ""

    case "$cmd" in

        stardash)
            echo "Syntax:"
            echo "  stardash"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  stardash"
            echo ""
            echo "Description:"
            echo "  Display the STAR system dashboard"
            ;;

        siteip)
            echo "Syntax:"
            echo "  siteip <domain>"
            echo ""
            echo "Arguments:"
            echo "  domain    Website domain"
            echo ""
            echo "Example:"
            echo "  siteip google.com"
            echo ""
                        echo "Description:"
            echo "  Get website IP addresses"
            ;;

        dns)
            echo "Syntax:"
            echo "  dns <domain>"
            echo ""
            echo "Arguments:"
            echo "  domain    Domain to look up"
            echo ""
            echo "Example:"
            echo "  dns google.com"
            echo ""
            echo "Description:"
            echo "  Look up DNS information"
            ;;

        pingtest)
            echo "Syntax:"
            echo "  pingtest <domain>"
            echo ""
            echo "Arguments:"
            echo "  domain    Host to test"
            echo ""
            echo "Example:"
            echo "  pingtest google.com"
            echo ""
            echo "Description:"
            echo "  Test network connectivity"
            ;;
       netinfo)
            echo "Syntax:"
            echo "  netinfo"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  netinfo"
            echo ""
            echo "Description:"
            echo "  Display network information"
            ;;

        trace)
            echo "Syntax:"
            echo "  trace <domain>"
            echo ""
            echo "Arguments:"
            echo "  domain    Destination host"
            echo ""
            echo "Example:"
            echo "  trace google.com"
            echo ""
            echo "Description:"
            echo "  Display the network route"
            ;;

        myip)
            echo "Syntax:"
            echo "  myip"
                       echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  myip"
            echo ""
            echo "Description:"
            echo "  Display local IP addresses"
            ;;

        cppbuild)
            echo "Syntax:"
            echo "  cppbuild <file.cpp>"
            echo ""
            echo "Arguments:"
            echo "  file.cpp    C++ source file"
            echo ""
            echo "Example:"
            echo "  cppbuild main.cpp"
            echo ""
            echo "Description:"
            echo "  Compile a C++ program"
            ;;

        cprun)
            echo "Syntax:"
            echo "  cprun <file.cpp> [arguments]"
            echo ""
            echo "Arguments:"
            echo "  file.cpp     C++ source file"
            echo "  arguments   Optional program arguments"
                       echo ""
            echo "Example:"
            echo "  cprun main.cpp"
            echo "  cprun main.cpp hello 123"
            echo ""
            echo "Description:"
            echo "  Compile and run a C++ program"
            ;;

        mkcpp)
            echo "Syntax:"
            echo "  mkcpp <filename>"
            echo ""
            echo "Arguments:"
            echo "  filename    New C++ filename"
            echo ""
            echo "Example:"
            echo "  mkcpp main"
            echo ""
            echo "Description:"
            echo "  Create a C++ source file"
            ;;

        py)
            echo "Syntax:"
            echo "  py <file.py> [arguments]"
            echo ""
            echo "Arguments:"
            echo "  file.py      Python source file"
            echo "  arguments   Optional program arguments"
            echo ""
            echo "Example:"
                       echo "  py main.py"
            echo ""
            echo "Description:"
            echo "  Execute a Python program"
            ;;

        js)
            echo "Syntax:"
            echo "  js <file.js> [arguments]"
            echo ""
            echo "Arguments:"
            echo "  file.js      JavaScript source file"
            echo "  arguments   Optional program arguments"
            echo ""
            echo "Example:"
            echo "  js main.js"
            echo ""
            echo "Description:"
            echo "  Execute a JavaScript program"
            ;;

        histlast)
            echo "Syntax:"
            echo "  histlast"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  histlast"
            echo ""
            echo "Description:"
                       echo "  Display recent commands"
            ;;

        histfind)
            echo "Syntax:"
            echo "  histfind <keyword>"
            echo ""
            echo "Arguments:"
            echo "  keyword    Search keyword"
            echo ""
            echo "Example:"
            echo "  histfind g++"
            echo ""
            echo "Description:"
            echo "  Search command history"
            ;;

        histcount)
            echo "Syntax:"
            echo "  histcount"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  histcount"
            echo ""
            echo "Description:"
            echo "  Count saved history lines"
            ;;

        histfile)
                   echo "Syntax:"
            echo "  histfile"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  histfile"
            echo ""
            echo "Description:"
            echo "  Display history file path"
            ;;

        histsearch)
            echo "Syntax:"
            echo "  histsearch"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  histsearch"
            echo ""
            echo "Description:"
            echo "  Display history search instructions"
            ;;

        sysinfo)
            echo "Syntax:"
            echo "  sysinfo"
            echo ""
            echo "Arguments:"
                       echo "  None"
            echo ""
            echo "Example:"
            echo "  sysinfo"
            echo ""
            echo "Description:"
            echo "  Display system information"
            ;;

        memory)
            echo "Syntax:"
            echo "  memory"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  memory"
            echo ""
            echo "Description:"
            echo "  Display memory usage"
            ;;

        disk)
            echo "Syntax:"
            echo "  disk"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  disk"
                       echo ""
            echo "Description:"
            echo "  Display disk usage"
            ;;

        processes)
            echo "Syntax:"
            echo "  processes"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  processes"
            echo ""
            echo "Description:"
            echo "  Display running processes"
            ;;

        monitor)
            echo "Syntax:"
            echo "  monitor"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  monitor"
            echo ""
            echo "Description:"
            echo "  Open system monitor"
            ;;
            
        uptime)
            echo "Syntax:"
            echo "  uptime"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  uptime"
            echo ""
            echo "Description:"
            echo "  Display system uptime"
            ;;

        update)
            echo "Syntax:"
            echo "  update"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  update"
            echo ""
            echo "Description:"
            echo "  Update installed APT packages"
            ;;

        cleanup)
            echo "Syntax:"
            echo "  cleanup"
                        echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  cleanup"
            echo ""
            echo "Description:"
            echo "  Clean APT cache"
            ;;

        reload)
            echo "Syntax:"
            echo "  reload"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  reload"
            echo ""
            echo "Description:"
            echo "  Reload Zsh configuration"
            ;;

        cls)
            echo "Syntax:"
            echo "  cls"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
                       echo ""
            echo "Example:"
            echo "  ll"
            echo ""
            echo "Description:"
            echo "  List files in long format"
            ;;

        la)
            echo "Syntax:"
            echo "  la"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  la"
            echo ""
            echo "Description:"
            echo "  List hidden files"
            ;;

        l)
            echo "Syntax:"
            echo "  l"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  l"
            echo ""
                        echo "Description:"
            echo "  List files"
            ;;

        home)
            echo "Syntax:"
            echo "  home"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  home"
            echo ""
            echo "Description:"
            echo "  Change directory to home"
            ;;

        help)
            echo "Syntax:"
            echo "  help [command]"
            echo ""
            echo "Arguments:"
            echo "  command    Optional command name"
            echo ""
            echo "Example:"
            echo "  help"
            echo "  help cprun"
            echo "  help syntax"
            echo ""
            echo "Description:"
            echo "  Display STAR TERMINAL help"
                       ;;

                help_advanced)
            echo "Syntax:"
            echo "  help_advanced"
            echo ""
            echo "Arguments:"
            echo "  None"
            echo ""
            echo "Example:"
            echo "  help_advanced"
            echo ""
            echo "Description:"
            echo "  Display all STAR TERMINAL commands"
            echo "  with syntax and descriptions."
            ;;

                *)
            print -P "%F{red}Unknown command: $cmd%f"
            echo "Type help to see available commands."
            return 1
            ;;
    esac

    print -P "\n%F{cyan}========================================%f"

    help_prepare_run "$cmd"
}



# ==========================================
# STAR TERMINAL RUN SYSTEM
# ==========================================

STAR_PENDING_COMMAND=""

help_prepare_run() {
    STAR_PENDING_COMMAND="$1"
}

run() {
    if [[ -z "$STAR_PENDING_COMMAND" ]]; then
        echo "No pending command."
        echo "Use: help <command>"
        return 1
    fi

    local cmd="$STAR_PENDING_COMMAND"

    case "$cmd" in
        stardash|netinfo|myip|histlast|histcount|histfile|histsearch|sysinfo|memory|disk|proce>
            if (( $# > 0 )); then
                echo "This command does not accept arguments."
                return 1
            fi
            STAR_PENDING_COMMAND=""
            "$cmd"
            ;;
        siteip|dns|pingtest|trace|cppbuild|cprun|mkcpp|py|js|histfind)
            if (( $# == 0 )); then
                echo "Arguments required."
                return 1
            fi
                        STAR_PENDING_COMMAND=""
            "$cmd" "$@"
            ;;
        *)
            STAR_PENDING_COMMAND=""
            echo "Command is not available."
            return 1
            ;;
    esac
}





help_advanced() {
    print -P "%F{cyan}  STAR TERMINAL ADVANCED HELP%f"
    print -P "%F{cyan}================================================%f"

    print -P "\n%F{yellow}[DASHBOARD]%f"
    printf "  %-22s - %s\n" "stardash" "システムダッシュボードを表示"

    print -P "\n%F{yellow}[NETWORK]%f"
    printf "  %-22s - %s\n" "siteip <domain>" "サイトのIPアドレスを取得"
    printf "  %-22s - %s\n" "dns <domain>" "DNS情報を取得"
    printf "  %-22s - %s\n" "pingtest <domain>" "ネットワーク接続を確認"
    printf "  %-22s - %s\n" "netinfo" "ネットワーク情報を表示"
    printf "  %-22s - %s\n" "trace <domain>" "通信経路を表示"
    printf "  %-22s - %s\n" "myip" "ローカルIPアドレスを表示"

    print -P "\n%F{yellow}[DEVELOPER]%f"
    printf "  %-22s - %s\n" "cppbuild <file.cpp>" "C++をコンパイル"
        printf "  %-22s - %s\n" "cprun <file.cpp>" "C++をコンパイルして実行"
    printf "  %-22s - %s\n" "mkcpp <filename>" "C++ファイルを作成"
    printf "  %-22s - %s\n" "py <file.py>" "Pythonを実行"
    printf "  %-22s - %s\n" "js <file.js>" "JavaScriptを実行"

    print -P "\n%F{yellow}[HISTORY]%f"
    printf "  %-22s - %s\n" "histlast" "最近の履歴を表示"
    printf "  %-22s - %s\n" "histfind <keyword>" "履歴を検索"
    printf "  %-22s - %s\n" "histcount" "履歴の行数を表示"
    printf "  %-22s - %s\n" "histfile" "履歴ファイルの場所"
    printf "  %-22s - %s\n" "histsearch" "履歴検索の説明"

    print -P "\n%F{yellow}[SYSTEM]%f"
    printf "  %-22s - %s\n" "sysinfo" "システム情報"
    printf "  %-22s - %s\n" "memory" "メモリ使用量"
    printf "  %-22s - %s\n" "disk" "ディスク使用量"
    printf "  %-22s - %s\n" "processes" "実行中のプロセス"
    printf "  %-22s - %s\n" "monitor" "システムモニター"
    printf "  %-22s - %s\n" "uptime" "稼働時間"
    printf "  %-22s - %s\n" "update" "パッケージを更新"
    printf "  %-22s - %s\n" "cleanup" "APTキャッシュを整理"

    print -P "\n%F{yellow}[TERMINAL]%f"
    printf "  %-22s - %s\n" "help" "通常ヘルプ"
    printf "  %-22s - %s\n" "help <command>" "個別コマンドの詳細"
    printf "  %-22s - %s\n" "help syntax" "構文の説明"
    printf "  %-22s - %s\n" "help_advanced" "詳細コマンド一覧"
    printf "  %-22s - %s\n" "reload" "設定を再読み込み"
    printf "  %-22s - %s\n" "cls" "画面をクリア"

    print -P "\n%F{cyan}================================================%f"
    print -P "%F{white}Syntax: <required> [optional] ... multiple%f"

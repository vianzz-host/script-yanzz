# Alias untuk bot
alias botstart='cd ~/repo-bot-anda && ./start-bot.sh'
alias botstop='screen -X -S telegram-bot quit && pkill -f "node index.js"'
alias botrestart='botstop && sleep 2 && botstart'
alias botstatus='screen -ls | grep telegram-bot'
alias botlog='tail -f ~/repo-bot-anda/bot.log'
alias botmenu='cd ~/repo-bot-anda && ./bot-manager.sh'

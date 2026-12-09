# FileShare Pro + KeyGate (Railway)

Website khulne se pehle Key lagti hai (KeyGate). Premium Key site se kharid sakte hain, Telegram bot se bhi Key ban/bik sakti hai.

## Railway Variables
- `ADMIN_USERNAME`, `ADMIN_PASSWORD`, `ADMIN_EMAIL` - FileShare admin account
- `ADMIN_PASSWORD` KeyGate panel ka password bhi yahi hai (panel me badal sakte ho)
- `BOT_TOKEN`, `TG_ADMIN_ID` - Telegram bot (ya /keygate.php?panel -> Settings se)
- `PORT` mat set karo - Railway khud deta hai

## Volume
Mount path `/data` (database + uploads + keys yahin save hote hain)

## Pehli baar
1. `https://tumhari-site/keygate.php?panel` kholo, `ADMIN_PASSWORD` se login
2. Plans tab me plans banao, UPI ID Settings me daalo, Key banao
3. Settings me Bot Token + Owner ID save karke "Webhook set" dabao
4. Public link `https://tumhari-site/` - Key maangega

## Logs
Railway -> Deployments -> View Logs me Apache requests, PHP errors aur `[KeyGate]` events (Key use, orders, panel actions) live dikhte hain.

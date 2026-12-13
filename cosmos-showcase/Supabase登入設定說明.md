# Supabase 登入設定

目前網站已準備登入介面與操作入口，但尚未連線 Supabase。請先建立專案，再完成以下設定。

1. 在 Supabase 建立專案，至專案設定的 API Keys 找到 Project URL 與 publishable key（或舊版 anon key）。
2. 在 Authentication 的 Users 建立系學會帳號，使用電子郵件與密碼。正式帳號的密碼由管理者設定，不要寫入 HTML，也不要傳給協作者。
3. 在 Authentication 設定中關閉公開註冊，或在資料庫與伺服器端建立明確的成員授權規則；不能只靠前端隱藏按鈕。
4. 編輯 `redesign-v3-cosmos.html`，找到 `ASSOCIATION_AUTH_CONFIG`，將 `url` 和 `publishableKey` 設為專案資料。請勿放入 service_role 或 secret key。
5. 若要使用展示用快速登入，另行建立獨立的展示帳號及隔離的展示資料，再將該帳號填到 `demoEmail` 和 `demoPassword`。這兩個值會公開於網站原始碼及登入介面，任何訪客都能使用；不要使用正式帳號或正式密碼，亦不要讓展示帳號修改正式資料。
6. 重新載入網站。登入後可操作活動、公告及交接編輯；未登入時這些入口會顯示登入視窗。

重要：目前活動、公告及交接資料仍儲存在各自瀏覽器的 LocalStorage，尚未同步到 Supabase，也沒有伺服器端權限保護。前端攔截不是安全邊界。若要正式共用，還需要建立資料表、以 Supabase 讀寫資料，並設定 Row Level Security（RLS）和必要的成員權限規則；完成後才能依權限保護共用資料。

參考文件：[Supabase 電子郵件密碼登入](https://supabase.com/docs/reference/javascript/auth-signinwithpassword)、[保護資料與 RLS](https://supabase.com/docs/guides/database/secure-data)。

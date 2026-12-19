# Batch + expiry

- Rows `app_settings` mein: `ag:lot:<id>` (aaya hua batch), `ag:use:<invoice>` (bill par kaunsa batch gaya). Sync / backup khud.
- Bacha hua = aaya - bill par MOJOODA miqdar (wapsi / delete khud durust). Koi alag adad save nahi.
- Batches ka jor stock se zyada ho to farq pehle expire hone wale se kata jata hai; kam ho to "bina batch".
- `products.expiry` (item par ek tareekh) tab chalti hai jab us item ka koi batch na ho.
- Hisaab: `lib/models/ag_lots.dart` (pure), DB: `lib/db/ag_lots_repository.dart`, test: `test/agri_test.dart`.

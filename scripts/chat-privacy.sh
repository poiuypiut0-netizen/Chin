#!/bin/sh
# يضيف فقرة الدردشة لصفحة سياسة الخصوصية
f=docs/privacy.html
grep -q 'chat-section' "$f" && { echo "OK (already added)"; exit 0; }
P='<div id="chat-section"><h2>الدردشة</h2><p>في اللعب أونلاين يمكنك إرسال رسائل نصية لخصمك. الرسائل تمر عبر Firebase وهي ليست مشفرة من طرف لطرف. عند الإبلاغ نحفظ آخر رسائل المحادثة ومعرّف الغرفة ومعرّف الجهاز العشوائي لمراجعتها. ممنوع الشتم والإهانة والمحتوى الجنسي وخطاب الكراهية والتهديد، ويمكنك حظر أي لاعب والإبلاغ عنه.</p><p dir="ltr">Online matches include text chat between the two players. Messages pass through Firebase and are not end-to-end encrypted. When a report is filed we store the last chat messages, the room code and a random device ID for review. Abusive, sexual, hateful or threatening content is prohibited. You can block and report any player in the app.</p></div>'
sed -i "s#</body>#$P</body>#" "$f" && grep -q 'chat-section' "$f" && echo OK

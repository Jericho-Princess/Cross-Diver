[_tb_system_call storage=system/_preview.ks ]

[mask time=10]
[bg  time="10"  method="crossfade"  storage="black-screen.png"  ]
[playbgm  volume="70"  time="1000"  loop="true"  storage="Creak.mp3"  fadein="true"  ]
[tb_show_message_window] 
[tb_image_show  time="10"  storage="default/item-frame.png"  width="424"  height="424"  x="818"  y="60"  _clickable_img=""  name="img_36"  ]
[tb_image_show  time="10"  storage="default/phone4.png"  width="220"  height="325"  x="920"  y="120"  _clickable_img=""  name="img_37"  ]
[mask_off time=10]
[tb_start_text mode=1 ]
新着メッセージ２件[p]
[_tb_end_text]

[eval exp="f.ch304_destination = 1"]

[stopse  time="1000"  buf="0"  ]
[name_you]

[tb_start_text mode=1 ]
（これは…アオハルさんからだ。）[p]
[_tb_end_text]

[cm  ]
[tb_hide_message_window  ]
[iscript]
(function () {
var meetingPlaces = ["", "聖見アートミュージアム", "Dawn’s Side", "祈りの丘 記念公園"];
var destination = meetingPlaces[f.ch304_destination] || "";
var messages = [
{text: "今日行く場所を送っておきます！！\n迷ったらとか迷いそうとか些細なことでもいいんで、\n何かあったら連絡くださいね！！"},
{filename: "オススメのルートとか.jpg", caption: destination}
];
var layer = TYRANO.kag.layer.getFreeLayer();
layer.find("#chapter306-roots-chat").remove();
var markup = [
'<div id="chapter306-roots-chat" class="noSwipe" role="dialog" aria-modal="true" aria-label="ROOTS 個別メッセージ" tabindex="0">',
'<style>',
'#chapter306-roots-chat{position:absolute;inset:0;width:1280px;height:720px;box-sizing:border-box;padding:126px 80px 76px;',
'background:#e6ebe1 url("./data/bgimage/roots_4.png") center / 100% 100% no-repeat;',
'color:#283831;font:23px/1.55 "Yu Gothic",Meiryo,sans-serif;cursor:pointer;}',
'#chapter306-roots-chat .chat-log{height:100%;overflow-y:auto;overscroll-behavior:contain;touch-action:pan-y}',
'#chapter306-roots-chat .received{box-sizing:border-box;width:max-content;max-width:100%;margin:0 0 12px;',
'padding:8px 15px;white-space:pre-line;overflow-wrap:anywhere;background:#fffdf7;border:1px solid #b1bdb1;border-radius:12px}',
'#chapter306-roots-chat .chat-name{display:block;font-size:16px;font-weight:bold}',
'#chapter306-roots-chat .file-attachment{display:flex;align-items:center;gap:12px;min-width:310px;margin:5px 0 2px;padding:10px 12px;background:#edf3e9;border:1px solid #aabfae;border-radius:9px}',
'#chapter306-roots-chat .file-type{display:grid;place-items:center;flex:none;width:46px;height:48px;border-radius:6px;background:#d5e4d7;color:#245545;font-size:14px;font-weight:bold}',
'#chapter306-roots-chat .file-name{display:block;color:#245545;font-size:21px;font-weight:bold}',
'#chapter306-roots-chat .file-caption{display:block;color:#526459;font-size:17px}',
'</style><div class="chat-log" role="log" aria-live="polite"></div></div>'
].join("");
layer.css("z-index", 9999999).append(markup).show();
var root = document.getElementById("chapter306-roots-chat");
var log = root.querySelector(".chat-log");
var index = 0;
var closed = false;
var ready = false;
function advance() {
if (closed || !ready) return;
ready = false;
if (index === messages.length) {
closed = true;
root.remove();
layer.hide();
TYRANO.kag.ftag.startTag("jump", {
storage: "chapter306.ks", target: "*roots_message_done"
});
return;
}
var row = document.createElement("div");
var name = document.createElement("span");
row.className = "received";
name.className = "chat-name";
name.textContent = "Tri-Heads";
row.appendChild(name);
var message = messages[index++];
if (message.filename) {
var file = document.createElement("div");
var type = document.createElement("span");
var detail = document.createElement("div");
var filename = document.createElement("strong");
file.className = "file-attachment";
type.className = "file-type";
type.setAttribute("aria-hidden", "true");
type.textContent = "JPG";
filename.className = "file-name";
filename.textContent = message.filename;
detail.appendChild(filename);
if (message.caption) {
var caption = document.createElement("span");
caption.className = "file-caption";
caption.textContent = message.caption;
detail.appendChild(caption);
}
file.appendChild(type);
file.appendChild(detail);
row.appendChild(file);
} else {
row.appendChild(document.createTextNode(message.text));
}
log.appendChild(row);
log.scrollTop = log.scrollHeight;
setTimeout(function () { ready = true; }, 180);
}
root.addEventListener("wheel", function (event) { event.stopPropagation(); });
root.addEventListener("click", function (event) {
event.stopPropagation();
if (window.getSelection && String(window.getSelection())) return;
advance();
});
root.addEventListener("keydown", function (event) {
event.stopPropagation();
if (!event.repeat && (event.key === "Enter" || event.key === " ")) {
event.preventDefault();
advance();
}
});
root.focus();
ready = true;
advance();
})();
[endscript]

[s  ]
*roots_message_done

[tb_show_message_window  ]
[name_clear]

[tb_start_text mode=1 ]
送られた画像ファイルには、[r]今日の集合場所の住所と道順、それと各ルートの予想混雑状況が記されていた。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（昨日は商店街で迷ってしまったが、今回はここまで詳細に書いてくれるとは…）[p]
さて…行くか。[p]
[_tb_end_text]

[tb_image_hide  time="1000"  ]
[jump  storage="chapter307.ks"  target=""  ]

[_tb_system_call storage=system/_chapter301.ks]

[call  storage="system/_chapter_init.ks"  target=""  ]
[stopbgm  time="1000"  fadeout="true"  ]
[tb_hide_message_window  ]
[name_clear]

[chara_hide_all  time="500"  ]
[skipstop]

[autostop]

[bg  storage="chapter-title.png"  time="1250"  method="crossfade"  wait="true"  ]
[playse  volume="70"  time="2000"  buf="0"  storage="chapter-title.mp3"  fadein="true"  ]
[layopt layer="0" page="fore" visible="true"]

[ptext layer="0" page="fore" name="chapter_title_number" x="0" y="218" width="1280px" align="center" size="60" face="'Times New Roman',serif" color="0xffffff" text="Chapter 3" time="1050"]

[ptext layer="0" page="fore" name="chapter_title_name" x="0" y="320" width="1280px" align="center" size="110" face="Georgia,'Times New Roman',serif" color="0xffffff" text="True Voice" time="1400"]

[l  ]
[free layer="0" page="fore" name="chapter_title_number" time="1500" wait="false"]

[free layer="0" page="fore" name="chapter_title_name" time="1500" wait="false"]

[bg  storage="black-screen.png"  time="1500"  method="crossfade"  wait="true"  ]
[place_bg storage="room205.png"]

[playse  volume="100"  time="1000"  buf="0"  storage="button-confirm-53.mp3"  loop="true"  ]
[wait  time="2000"  ]
[name_clear]

[tb_start_text mode=1 ]
端末の通知音で俺は目が覚めた。端末には誰かのIDが表示されている。[p]
[_tb_end_text]

[tb_image_show  time="0"  storage="default/item-frame.png"  width="424"  height="424"  x="818"  y="60"  _clickable_img=""  name="img_7"  ]
[tb_image_show  time="1000"  storage="default/phone4.png"  width="221"  height="331"  x="919"  y="112"  _clickable_img=""  ]
[wait  time="2000"  ]
[stopse  time="1000"  buf="0"  ]
[tb_image_hide  time="1000"  ]
[cm  ]
[tb_hide_message_window  ]
[iscript]
(function () {
var messages = [
"戻ってきたんですか？いつ頃、戻って来ました？",
"突然の連絡、本当にすみません。\nずっと前から、どうしてもサブリナさんに会いたくて連絡しました。",
"あなたに会って話したいことがあるんです。よかったら僕のショーに来てください。\n商店街の奥に広場があります。",
"来週土曜の17：00から僕はショーをやってます。\n１時間ぐらいやってるんで、そこで会えたら嬉しいです。待ってますね。"
];
var layer = TYRANO.kag.layer.getFreeLayer();
layer.find("#chapter301-roots-chat").remove();
var markup = [
'<div id="chapter301-roots-chat" class="noSwipe" role="dialog" aria-modal="true" aria-label="ROOTS 個別メッセージ" tabindex="0">',
'<style>',
'#chapter301-roots-chat{position:absolute;inset:0;width:1280px;height:720px;box-sizing:border-box;padding:126px 80px 76px;',
'background:#e6ebe1 url("./data/bgimage/roots_4.png") center / 100% 100% no-repeat;',
'color:#283831;font:23px/1.55 "Yu Gothic",Meiryo,sans-serif;cursor:pointer;}',
'#chapter301-roots-chat .chat-log{height:100%;overflow-y:auto;overscroll-behavior:contain;touch-action:pan-y}',
'#chapter301-roots-chat .received{box-sizing:border-box;width:max-content;max-width:100%;margin:0 0 12px;',
'padding:8px 15px;white-space:pre-line;overflow-wrap:anywhere;background:#fffdf7;border:1px solid #b1bdb1;border-radius:12px}',
'#chapter301-roots-chat .chat-name{display:block;font-size:16px;font-weight:bold}',
'</style><div class="chat-log" role="log" aria-live="polite"></div></div>'
].join("");
layer.css("z-index", 9999999).append(markup).show();
var root = document.getElementById("chapter301-roots-chat");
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
storage: "chapter301.ks", target: "*roots_message_done"
});
return;
}
var row = document.createElement("div");
var name = document.createElement("span");
row.className = "received";
name.className = "chat-name";
name.textContent = "Tri-Heads";
row.appendChild(name);
row.appendChild(document.createTextNode(messages[index++]));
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
[name_you]

[tb_start_text mode=1 ]
このＩＤは…たしか…いつかのチャットで見たような気がするな。[p]
（それより、どうして俺の端末のＩＤを知っているんだ？）[p]
（前にこの端末を持っていた人間を知っているのか？）[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
見ず知らずの人間からの誘いに乗るのはどうなのだろうか？[p]
だが、このメッセージをくれた人はこのＩＤのことを知っている。[p]
この街で何があったのか、そして何故自分が呼ばれたのか。[r]もしかしたら、それがわかるかもしれない。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（商店街か…行くしかないか。）[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="0"  storage="front-door-open.mp3"  ]
[jump  storage="chapter302.ks"  target=""  ]

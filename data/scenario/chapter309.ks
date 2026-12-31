[_tb_system_call storage=system/_chapter309.ks]

[call  storage="system/_chapter_init.ks"  target=""  ]
[stopbgm  time="1000"  fadeout="true"  ]
[place_title text="自宅"]

[place_bg storage="room205.png"]

*Question

[name_you]

[tb_start_text mode=4 ]
（俺はどうしたら良いのだろうか…）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter309.ks"  size="25"  text="聖書を読む"  target="*bible"  ]
[glink  color="black"  storage="chapter309.ks"  size="25"  text="寝る"  target="*sleep"  ]
[s  ]
*bible

[tb_eval  exp="f.faith+=1"  name="faith"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.knowledge+=1"  name="knowledge"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.empathy+=1"  name="empathy"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.occult-=2"  name="occult"  cmd="-="  op="t"  val="2"  val_2="undefined"  ]
[name_you]

[tb_start_text mode=1 ]
（俺はあの時、何て言うべきだったのだろうか？）[p]
（もしかしたら＜ここ＞にそれがあるかもしれない。）[p]
[_tb_end_text]

[name_bible]

[tb_start_text mode=1 ]
旧約聖書 イザヤ書 ４３：３～４[r]私は主、あなたの神、あなたの救い主、イスラエルの聖なる神だ。[p]
旧約聖書 イザヤ書 ４３：３～４[r]私はあなたを自由の身とする代わりに、エジプトとエチオピヤとセバを与えた。[r]あなたを生かすために他の者が犠牲になった。[p]
旧約聖書 イザヤ書 ４３：３～４[r]あなたのいのちを買い戻すため、他の者のいのちと交換した。[r]私にとって、あなたは高価で尊いからだ。私はあなたを愛している。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（俺も神に愛されている。そしてアオハルさんだって…）[p]
[_tb_end_text]

*devotion

[tb_start_text mode=4 ]
（ほかの箇所も読んでおこうか…）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter309.ks"  size="25"  text="神は人の内側を見ないという嘘に対して"  target="*bible1"  ]
[glink  color="black"  storage="chapter309.ks"  size="25"  text="人の傷は癒えないという嘘に対して"  target="*bible2"  ]
[glink  color="black"  storage="chapter309.ks"  size="25"  text="信仰が無いと神に愛されないという嘘に対して"  target="*bible3"  ]
[glink  color="black"  storage="chapter309.ks"  size="25"  text="勉強を終える"  target="*bible4"  ]
[s  ]
*bible1

[tb_start_text mode=1 ]
旧約聖書  サムエル記上 １６：７[r]しかし主はサムエルに仰せられた。彼の容貌や、背の高さを見てはならない。[r]わたしは彼を退けている。人が見るようには見ないからだ。[r]人はうわべを見るが、主は心を見る。[p]
[_tb_end_text]

[jump  storage="chapter309.ks"  target="*devotion"  ]
*bible2

[tb_start_text mode=1 ]
旧約聖書 詩編 １４７：３ [r]主は心の打ち砕かれた者をいやし、彼らの傷を包む。[p]
[_tb_end_text]

[jump  storage="chapter309.ks"  target="*devotion"  ]
*bible3

[tb_start_text mode=1 ]
新約聖書 ローマ人への手紙 ５：８[r]私たちがまだ罪人であった時、キリストが私達の為に死んでくださったことにより、[r]神は私たちに対するご自身の愛を明らかにしておられます。[p]
[_tb_end_text]

[jump  storage="chapter309.ks"  target="*devotion"  ]
*bible4

[name_you]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[jump  storage="chapter309.ks"  target="*Question"  ]
*sleep

[name_you]

[tb_start_text mode=1 ]
（また明日、アオハルさんに連絡でもしてみようか…応えてくれるかな。）[p]
[_tb_end_text]

[tb_hide_message_window  ]
[bg  time="2000"  method="crossfade"  storage="black-screen.png"  wait="true"  ]
[wait  time="2000"  ]
[playse  volume="100"  time="1000"  buf="0"  storage="button-confirm-53.mp3"  loop="true"  ]
[wait  time="3000"  ]
[place_bg storage="room205.png"]

[tb_image_show  time="0"  storage="default/item-frame.png"  width="424"  height="424"  x="818"  y="60"  _clickable_img=""  name="img_52"  ]
[tb_image_show  time="1000"  storage="default/phone4.png"  width="220"  height="325"  x="920"  y="120"  _clickable_img=""  name="img_53"  ]
[name_roots]

[tb_start_text mode=1 ]
新着メッセージ１件[p]
[_tb_end_text]

[stopse  time="1000"  buf="0"  ]
[cm  ]
[tb_hide_message_window  ]
[iscript]
(function () {
var messages = [
"あれから少し考えたんだ。やっぱり君はこの街に来るべくして、来てくれたんだ。",
"前にこの街にいたSabrina109と違っても、\n俺にとっては君が最後のチャンスかもしれないんだ。",
"頼みがある。俺の中にいる別の俺と会ってみてほしいんだ。\n君も＜そういうの＞ができるんだろ？\nそいつは閉じ込められていてさ、大事な奴なんだ。",
"この話の意味がわからないなら、無視してくれても構わない。\nでも、返事が来たら嬉しい。",
"あの海の見えるテラスにいる。\nもう１度、ちゃんと君と会ってみたい。"
];
var layer = TYRANO.kag.layer.getFreeLayer();
layer.find("#chapter309-roots-chat").remove();
var markup = [
'<div id="chapter309-roots-chat" class="noSwipe" role="dialog" aria-modal="true" aria-label="ROOTS 個別メッセージ" tabindex="0">',
'<style>',
'#chapter309-roots-chat{position:absolute;inset:0;width:1280px;height:720px;box-sizing:border-box;padding:126px 80px 76px;',
'background:#e6ebe1 url("./data/bgimage/roots_4.png") center / 100% 100% no-repeat;',
'color:#283831;font:23px/1.55 "Yu Gothic",Meiryo,sans-serif;cursor:pointer;}',
'#chapter309-roots-chat .chat-log{height:100%;overflow-y:auto;overscroll-behavior:contain;touch-action:pan-y}',
'#chapter309-roots-chat .received{box-sizing:border-box;width:max-content;max-width:100%;margin:0 0 12px;',
'padding:8px 15px;white-space:pre-line;overflow-wrap:anywhere;background:#fffdf7;border:1px solid #b1bdb1;border-radius:12px}',
'#chapter309-roots-chat .chat-name{display:block;font-size:16px;font-weight:bold}',
'#chapter309-roots-chat .chat-paragraph{margin:0}',
'#chapter309-roots-chat .chat-paragraph + .chat-paragraph{margin-top:9px}',
'</style><div class="chat-log" role="log" aria-live="polite"></div></div>'
].join("");
layer.css("z-index", 9999999).append(markup).show();
var root = document.getElementById("chapter309-roots-chat");
var log = root.querySelector(".chat-log");
var row = document.createElement("div");
var name = document.createElement("span");
row.className = "received";
name.className = "chat-name";
name.textContent = "Tri-Heads";
row.appendChild(name);
log.appendChild(row);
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
storage: "chapter309.ks", target: "*roots_message_done"
});
return;
}
var paragraph = document.createElement("p");
paragraph.className = "chat-paragraph";
paragraph.textContent = messages[index++];
row.appendChild(paragraph);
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

[tb_start_text mode=4 ]
…。
[_tb_end_text]

[wait  time="2000"  ]
[glink  color="black"  storage="chapter309.ks"  size="35"  text="彼に会いに行く"  target="*goout"  ]
[s  ]
*goout

[name_you]

[tb_start_text mode=1 ]
よし、行くか。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[tb_image_hide  time="1000"  ]
[playse  volume="70"  time="1000"  buf="3"  storage="front-door-open.mp3"  ]
[stopse  time="1000"  buf="0"  fadeout="true"  ]
[place_title text="海沿いのテラス"]

[playse  volume="65"  time="1000"  buf="0"  storage="wave.mp3"  fadein="true"  loop="true"  ]
[place_bg storage="seaside-terrace_2.png"]

[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu-5.png"  width="570"  height="858"  left="355"  top="78"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
来てくれたのか、こんな夜中だというのに。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
こちらも会いたくなってしまったようでね。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そうか。[p]
あの店に通い続けてくると、少しずつ見えてくるんだ。自分の心の世界ってやつさ。[p]
夢やあの店のセラピーで、自分の世界を自分が歩き回っている。[p]
自分の心を客観視するのも、そして主観で見るのも俺たちは得意なんだ。[p]
だから理解できる。やっぱりそういう世界もあるんだろう、ってな。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="2000"  ]
[tb_show_message_window  ]
[name_aoharu]

[tb_start_text mode=1 ]
ある人が言っていたけどさ、そういう世界に入れる人間もいるらしい。[r]＜Sabrina109＞のＩＤを持っている人間がきっとそうなんだと、確信したんだ。[p]
そして、アンタはやってきた。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="2000"  ]
[tb_show_message_window  ]
[tb_start_text mode=4 ]
ドアは開けてある。頼んだよ。
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter309.ks"  size="35"  text="ダイブする"  target="*Dive"  ]
[s  ]
*Dive

[chara_hide  name="アオハル"  time="5000"  wait="false"  ]
[stopse  time="1000"  buf="0"  fadeout="true"  ]
[name_you]

[tb_start_text mode=1 ]
行くぞ！！ダイブだ！！[p]
[_tb_end_text]

[tb_hide_message_window  ]
[playse  volume="100"  time="1000"  buf="1"  storage="dive.mp3"  ]
[bg  time="2000"  method="crossfade"  storage="black-screen.png"  wait="true"  ]
[jump  storage="chapter310.ks"  target=""  ]

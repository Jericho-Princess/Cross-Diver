[_tb_system_call storage=system/_chapter302.ks]

[call  storage="system/_chapter_init.ks"  target=""  ]
[eval exp="f.ch302_visited = 0"]

[place_title text="商店街"]

[playbgm  volume="70"  time="1000"  loop="true"  storage="180309.mp3"  fadein="true"  ]
[place_bg storage="arcade.png"]

[name_clear]

[if exp="f.ch2_street_done == 1"]

[tb_start_text mode=1 ]
商店街エリアだ。この場所にはあまり足を踏み入れたくなかったが、今回は仕方ない。[p]
以前訪れた時は、そこまで探索はしなかった。相変わらず少しアングラな雰囲気が漂っている。[p]
[_tb_end_text]

[else]

[tb_start_text mode=1 ]
ここが商店街エリアだ。[r]街の中心部から少し外れると、住宅地やこのような商店街が広がっているようだ。[p]
歴史を感じさせる古い店もあり、その多くが廃業しているようだ。[p]
新しくできた店もいくつかあるようだが…[r]占い屋、ヨガ、探偵事務所、呼吸法セミナー塾、笑顔実践教室など、[r]どれも少し怪しい雰囲気が漂っている。[p]
[_tb_end_text]

[endif]

[name_you]

[tb_start_text mode=1 ]
（商店街の奥に広場がある。メッセージではたしかそう言っていたはずだ。）[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
今の時刻は１６：４５。夕方近いこの時間でも人通りは少なかった。[p]
[_tb_end_text]

[place_bg storage="arcade-crossroad.png"]

[name_you]

[tb_start_text mode=1 ]
（さて、その広場はどこだ？場所と名前ぐらい聞いておけばよかったな…）[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
この商店街は思ったよりも広いようだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（ダメだ…全く見当がつかない。）[p]
[_tb_end_text]

[tb_start_text mode=4 ]
（広場を見つける最善手は…）
[_tb_end_text]

[wait  time="1000"  ]
*street_menu

[name_clear]

[if exp="(f.ch302_visited & 1) === 0"]

[glink  color="black"  storage="chapter302.ks"  size="25"  text="近くの探偵事務所で聞く"  target="*street_detective"  ]
[else]

[glink  color="gray"  storage="chapter302.ks"  size="25"  text="近くの探偵事務所で聞く"  target="*street_menu"  ]
[endif]

[if exp="(f.ch302_visited & 2) === 0"]

[glink  color="black"  storage="chapter302.ks"  size="25"  text="遠くに見える大きなお店を目指す"  target="*street_theater"  ]
[else]

[glink  color="gray"  storage="chapter302.ks"  size="25"  text="遠くに見える大きなお店を目指す"  target="*street_menu"  ]
[endif]

[glink  color="black"  storage="chapter302.ks"  size="25"  text="通行人を探して聞く"  target="*street_mizuchi"  ]
[iscript]
// 既読の選択肢は表示順を保ったまま操作を無効にする。
(function () {
var buttons = TYRANO.kag.layer.getFreeLayer().find(".glink_button");
var visited = f.ch302_visited;
buttons.slice(-3).each(function (index) {
if (index < 2 && (visited & (1 << index))) {
this.style.pointerEvents = "none";
this.setAttribute("aria-disabled", "true");
this.setAttribute("tabindex", "-1");
}
});
}());
[endscript]

[s  ]
*street_detective

[place_title text="クラーズ 探偵事務所"]

[eval exp="f.ch302_visited = (f.ch302_visited | 1)"]

[place_bg storage="crase-closed.png"]

[name_clear]

[tb_start_text mode=1 ]
[font color=#FFF100] ＜クラーズ探偵事務所＞[resetfont]だ。[p]
探偵事務所ならここに詳しい人間がいると思っていたが、今は閉業しているようだ。[r]窓も閉められており、人の気配も無い。[p]
事務所前には頭蓋骨のような不気味な装飾が飾られている。[p]
ここは暗い雰囲気に包まれており、目の前にいるだけで息苦しく感じるようだ。[p]
玄関扉には張り紙が貼ってある。[p]
＜諸事情により、現在依頼は受け付けておりません。＞[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（探偵事務所にしては悪趣味だな…ここに情報は無さそうだ。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（さて、次はどうする…？）[p]
[_tb_end_text]

[place_bg storage="arcade-crossroad.png"]

[jump  storage="chapter302.ks"  target="*street_menu"  ]
*street_theater

[place_title text="Figaro Theater"]

[eval exp="f.ch302_visited = (f.ch302_visited | 2)"]

[place_bg storage="figaro-theater.png"]

[name_clear]

[tb_start_text mode=1 ]
[font color=#FFF100] ＜Figaro Theater（フィガロ・シアター）＞[resetfont]だ。[r]この商店街にこんな大きな劇場があったなんて、知らなかった。[p]
舞台演劇のチケットが売っている。ここは古い建物だが、まだ運営しているようだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（受付で広場までの道を聞いてみようか。）[p]
[_tb_end_text]

[place_bg storage="figaro-theater-entrance.png"]

[name_clear]

[tb_start_text mode=1 ]
受付チケット売り場だ。窓の向こうに受付係の男性がいるようだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（派手な髪色だ…）[p]
すみません、ちょっと聞きたいんですけど？[p]
[_tb_end_text]

[speaker name="受付"]

[tb_start_text mode=1 ]
はいはい…今、売ってるやつだと…「水の底まで」が大人１枚で2200円です。[r]ドリンクは別料金で、これは…プレミアム席は無いですね。[p]
他だと…「魔女狩りの夜」だと…えぇ…席がまだあるかな…ちょっと待ってよ…[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いや、ただ道を聞きたいだけなんですけど。[p]
[_tb_end_text]

[speaker name="受付"]

[tb_start_text mode=1 ]
あぁ、そうですか。[p]
[_tb_end_text]

[wait  time="1200"  ]
[tb_start_text mode=1 ]
…チッ。[p]
…チケットは買わないの？じゃあ、わかんねぇっすね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そうですか、すみませんでした。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（ムカつくヤツだな。それにしても、ここも嫌な雰囲気だ。）[p]
（演劇に詳しくはないが、見たくなってもここは避けよう。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（さて、次はどうする…？）[p]
[_tb_end_text]

[place_bg storage="arcade-crossroad.png"]

[jump  storage="chapter302.ks"  target="*street_menu"  ]
[place_title text=""]

*street_mizuchi

[name_clear]

[tb_start_text mode=1 ]
こういう時は人に道を聞くべきだ。そう思って、俺は通行人を探した。[p]
しかし、この場所では人とほとんどすれ違わなかった。[p]
そう思って歩いている間、遠くからずっと１人の男がこちらを見ていたのだ。[p]
[_tb_end_text]

[place_bg storage="street-stall1.png"]

[name_clear]

[tb_start_text mode=1 ]
彼はどうやら道沿いに露店を開いているようだ。あの人に聞いてみよう。[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
お、やっと眼が合ったね？ずっと待ってたんだよ？[p]
眼が合ったなら、お話ししないといけないね？[p]
探し物かな？俺の店で見つかるかもね？[p]
こっち来てよ。お兄さんとはすぐ仲良くなれそうだ。[p]
[_tb_end_text]

[place_bg storage="street-stall2.png"]

[name_someone]

[tb_start_text mode=1 ]
お兄さん、俺の店を見て行ってくれよ！！[r]珍しいのが入ったからさ。すごい良いヤツなんだよ？[p]
俺達、運が良いわけ。わかるでしょ？わかるよね？[p]
[_tb_end_text]

[name_mizuchi]

[tb_start_text mode=1 ]
俺は[font color=#FFF100] ＜ミヅチ＞[resetfont]。そう呼んでくれ。[r]今日から友達だからさ、仲良くしようよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（ずいぶんと気さくな人だ。この商店街では珍しいタイプの人だ。）[p]
（それよりこれは何だ？何かの食材か？）[p]
（それに妙な臭いがする。とりあえず愛想よくしておこう。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あぁ…これは良いですね。[p]
[_tb_end_text]

[tb_image_show  time="0"  storage="default/item-frame.png"  width="424"  height="424"  x="818"  y="60"  _clickable_img=""  name="img_98"  ]
[tb_image_show  time="1000"  storage="default/suitetsu.png"  width="313"  height="209"  x="876"  y="167"  _clickable_img=""  name="img_98"  ]
[tb_start_text mode=1 ]
それじゃあ…このキクラゲみたいなのは？[p]
[_tb_end_text]

[name_mizuchi]

[tb_start_text mode=1 ]
あ、これ？これはね、キクラゲじゃないよ。[p]
水蛭（スイテツ）だよ。簡単に言うとヒルよ、ヒル。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ヒル？血を吸うブヨブヨの…？[p]
[_tb_end_text]

[name_mizuchi]

[tb_start_text mode=1 ]
そうだよ。それを乾燥させたやつ。血流改善とか生理痛の痛みによく効くよ？[r]どうこれ？安くしとくよ？新規歓迎のビギナーズラックってことでさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（うげ…なんてものを売ってるんだ、こいつは。）[p]
[_tb_end_text]

[tb_image_hide  time="1000"  ]
[name_mizuchi]

[tb_start_text mode=1 ]
他に最近入荷したやつなら…こっちかな？[p]
こっちは地竜（ジリュウ）で、ミミズの干物だね。[r]解熱作用とか痙攣とかへの効能があって、普通の店じゃ売ってないよ？[r]このエリアだと、俺からじゃないと買えないかな？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あ、いや、実は道を聞きたくて、話しかけたんですよ。[r]広場への行き方を教えてくれたら、嬉しいんですけど。[p]
[_tb_end_text]

[name_mizuchi]

[tb_start_text mode=1 ]
広場？広場ならあそこかもな？[p]
広場なら、この十字路をこっちにまっすぐ行って…[r]しばらくあっちでクイッと左かな。[p]
そんでグっと進んでったらすぐだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ありがとうございます。商品も欲しくなったら、また来ますね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（あっち？来た道を戻るのか？すると少し奥まで行き過ぎてしまったようだ。）[p]
[_tb_end_text]

[name_mizuchi]

[tb_start_text mode=1 ]
オッケー！！いつでも来てよ！！顔を覚えたからさ。[p]
また会ったらさ、絶対に声かけるからね？[p]
[_tb_end_text]

[place_title text="商店街"]

[place_bg storage="arcade-chifuyu.png"]

[name_you]

[tb_start_text mode=1 ]
（まっすぐ行って、しばらくして左。って言われたが…）[p]
（ここは商店街入口付近のようだが？）[p]
（さっきもこの場所を通ったような気がするぞ？）[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
ちょっとそこの人。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（誰だ？…俺に話しかけてるのか？）[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
そう。今、少し反応したあなた。[p]
[_tb_end_text]

[chara_show  name="チフユ"  storage="chara/13/chifuyu-1.png"  width="704"  height="1056"  left="297"  top="61"  time="1000"  wait="true"  reflect="false"  ]
[name_clear]

[tb_start_text mode=1 ]
その女性は黒かった。[p]
服や靴、髪やその視線でさえ、その女性は黒かった。[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
さっきからどうしたの？同じ道をぐるぐる周っちゃってさ。[r]気になって話しかけちゃったわ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あ、いや…知人？に誘われて来たが、場所がわからなくて迷ってるところです。[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
あなた、最近聖見に来た人？あんまり見かけない顔してる。[r]アステリアの人でもないようだし、何の目的でこの街へ来たの？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（目的か。どう答えるべきだろうか…）[p]
[_tb_end_text]

[tb_start_text mode=4 ]
（俺がこの街に来た目的は…）
[_tb_end_text]

[wait  time="1000"  ]
[glink  color="black"  storage="chapter302.ks"  size="25"  text="ただの観光だ"  target="*chifuyu_intro_a"  ]
[glink  color="black"  storage="chapter302.ks"  size="25"  text="霊的解放の為の活動をしている"  target="*chifuyu_intro_b"  ]
[glink  color="black"  storage="chapter302.ks"  size="25"  text="超自然的な物を研究している"  target="*chifuyu_intro_c"  ]
[s  ]
*chifuyu_intro_a

[name_you]

[tb_start_text mode=1 ]
ただの観光です。[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
観光？[p]
[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-2.png"  ]
[tb_start_text mode=1 ]
ふーん…観光ね…[p]
[_tb_end_text]

[wait  time="1000"  ]
[tb_start_text mode=1 ]
そんな大きな使命を持って観光気分なんて、タフな人ね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
大きな使命…ですか？[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
あるんでしょ？そういうの。[r]私ね、そういうの、なんとなくわかるのよね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（この人…俺のことを知っているのか？どうやって知った？）[p]
（適当に言っている…というわけではないようだ。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どうしてそういうのがわかるんですか？[p]
[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-4.png"  ]
[name_someone]

[tb_start_text mode=1 ]
あぁ、そういう素質かな？[p]
[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-2.png"  ]
[tb_start_text mode=1 ]
あ、そうだ。[p]
そこの店、私の店なの。良かったらどう？[r]一杯、ごちそうするよ。飲み物は紅茶でいい？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（どうやって見抜いたのだろうか？この人も何か不思議な能力があるのか？）[p]
（もう少しだけ話を聞いてみるか。）[p]
[_tb_end_text]

[jump  storage="chapter302.ks"  target="*chifuyu_intro_common"  ]
*chifuyu_intro_b

[name_you]

[tb_start_text mode=1 ]
ミニストリーの為です。言っても理解されるかはわかりませんが、[r]俺はキリスト教徒で、霊的解放の為の活動をしているんです。[p]
[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-3.png"  ]
[name_someone]

[tb_start_text mode=1 ]
霊的解放運動…！？[p]
そっか…やっぱり…この街なんだ…。[p]
[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-4.png"  ]
[tb_start_text mode=1 ]
前にもね、同じような人が何回かこの街に来てたのよ。[r]けっこう前の話だけどね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
同じような人！？どんな人だった！？そいつは今どこにいる！？[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
えっと…まぁ、話すと長くなるね。[p]

[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-2.png"  ]
[tb_start_text mode=1 ]
あ、そこの店、私の店なの。ちょっと寄ってく？[r]一杯、ごちそうするよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（この人は何か知っている。どうしても聞いておきたい情報がたくさんある。）[p]
（少し寄り道になるが、話を聞いておこう。）[p]
[_tb_end_text]

[jump  storage="chapter302.ks"  target="*chifuyu_intro_common"  ]
*chifuyu_intro_c

[name_you]

[tb_start_text mode=1 ]
超自然的な物を研究するために来ています。神とか霊とか真理とか、そういったものを。[p]
[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-2.png"  ]
[name_someone]

[tb_start_text mode=1 ]
へぇ、そういう神秘を学んでるのね。[p]
ってことは…やっぱりあなたもアステリアなの？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
アステリア？いや、そういうのは知らないです。[r]ROOTSか何かでその名前を聞いたことはあるけど…[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
ふーん…[p]
[_tb_end_text]

[wait  time="1000"  ]
[tb_start_text mode=1 ]
ていうか…あなた、そんな眼してるけど…[p]
あなた、もしかして＜視える人＞？[p]
もしかして…＜そういうの＞と対話とかもできる人？[r]そのためにこの街にやってきたの？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
え！？あ、いや…どうして？[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
…やっぱりね。[p]
なんとなく、そんな気がするの。[r]私、眼を見たらわかるのよ、そういうことはね。[p]
[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-4.png"  ]
[tb_start_text mode=1 ]
たしか、前にもそんな人が街に来てたような…？[p]
[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-2.png"  ]
[tb_start_text mode=1 ]
あ、そうだ。[p]
そこの店、私の店なの。良かったらどう？[r]一杯、ごちそうするよ。飲み物は紅茶でいい？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（どうやって見抜いたのだろうか？この人も何か不思議な能力があるのか？）[p]
（もう少しだけ話を聞いてみるか…）[p]
[_tb_end_text]

*chifuyu_intro_common

[jump  storage="chapter303.ks"  target=""  ]

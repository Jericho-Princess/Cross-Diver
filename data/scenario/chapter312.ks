[_tb_system_call storage=system/_chapter312.ks]

[call  storage="system/_chapter_init.ks"  target=""  ]
[cm  ]
*start

[if exp="typeof f.mental !== 'number' && typeof f.mental_max !== 'number'"]

[new_game_init]

[endif]

[if exp="typeof f.mental_max !== 'number'"]

[eval exp="f.mental_max = 100"]

[endif]

[if exp="typeof f.mental !== 'number'"]

[eval exp="f.mental = f.mental_max"]

[endif]

[eval exp="f.gameover_retry_id = 312"]

[playse  volume="15"  time="1000"  buf="0"  storage="breathing.mp3"  loop="true"  fadein="true"  ]
[place_title text="アオハルの心の世界/n３Ｆ　楽屋"]

[place_bg storage="aoharu-theater_makeroom-1.png" dive_gauge="true"]

[name_you]

[tb_start_text mode=1 ]
さぁ起きて、アオハルさん。終わりましたよ。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
…さっきのやつは？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
この劇場から追い出しておきました。[r]もうあいつが帰ってくることはないでしょう。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そっか…ありがとう。[p]
それなら…ちょっとはマシになるかもね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ずっと良くなりますよ。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
わかった…[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
（思ったより元気がない様子だ。回復まで時間がかかるパターンかもしれない。）[p]
（でも…大丈夫だ。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（神様、今ここに彼がいます。彼の傷ついた心にどうか触れてください。）[p]
（彼の痛みに主が触れてくださいますように…）[p]
[_tb_end_text]

[name_clear]

[bg  time="3000"  method="crossfade"  storage="aoharu-theater_makeroom-4.png"  ]
[name_clear]

[tb_start_text mode=1 ]
世界は少しだけ明るくなり、そして、[font color=#FFF100]＜彼＞[resetfont]は来てくれた…。[p]
[_tb_end_text]

[place_bg storage="aoharu-theater_makeroom-4.png"]

[name_jesus]

[tb_start_text mode=1 ]
君か…[p]
ずっと私に会いたがってくれたのに、遅くなってすまない。[p]
さぁ、立って。一緒に帰ろう。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
この人は…？[p]
[_tb_end_text]

[place_bg storage="aoharu-theater_makeroom-5.png"]

[tb_start_text mode=1 ]
ちょっと待って…みんなはどう思う？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どうして確認を？アオハルさんが、ずっとこの時を待っていたはずでは？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ちょっと待って…誰がこの人に会いたがっていたっけ？[r]すぐ確認するね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ちょっと、もういい加減に…[p]
[_tb_end_text]

[name_jesus]

[tb_start_text mode=1 ]
…。[p]
私はいつまでも待っているよ。今日は会えて嬉しかった。[r]また会えると良いね。[p]
[_tb_end_text]

[bg  time="3000"  method="crossfade"  storage="aoharu-theater_makeroom-6.png"  cross="false"  ]
[place_bg storage="aoharu-theater_makeroom-6.png"]

[name_clear]

[tb_start_text mode=1 ]
＜彼＞は微笑みを残して、どこかへ去ってしまった…。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[place_bg storage="aoharu-theater_makeroom-2.png"]

[chara_show  name="アオハル"  time="1000"  wait="true"  storage="chara/14/aoharu_backstage-1.png"  width="644"  height="968"  left="324"  top="70"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
そもそもサブリナさんのこと…誰が言い始めたんだっけ？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…アオハルさんですよ。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あぁ、そう言えばそうだったね。[p]
それはどこに立ってた僕？ステージ？照明台？それともエレベーターの？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
今喋ってるあなたですよ！！他の人は知らないって言ってましたよ！！[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どうして自分の思ったことを信じられないんですか？[r]なんでいつも自分を偽るんですか！？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あなたは人に忘れられるのが怖いみたいなことばっかり言ってました。[p]
周りの人があなたを信じてないみたいに言っていたけど、それは違う！！[r]あなたが人を信じてないんですよ！！[p]
いや…それよりももっとひどい。[p]
あなたは自分のことすら信じられていないじゃないですか！！[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="600"  cross="true"  storage="chara/14/aoharu_backstage-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
だって…僕はここにいてはいけないんだよ。無理なんだよ。[r]ホントは信じたいよ？でも…無理だった。[p]
ここには僕よりも立派な他の３人がいる。僕がいると邪魔になってしまうんだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どうしてそんな風に思うんですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
僕はね、ちゃんとした普通の人になりたい。悪い所は全部無くしていきたい。[p]
嘘つきで弱い僕なんか、完全に無くしてしまいたいんだ。[r]僕は不必要な人間なんだよ。[p]
誰も僕なんかを、いや…自分でさえ、僕のことをいらないって思ってる。[p]
僕はもう、ここにいるべきじゃないんだよ…[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="3000"  ]
[tb_show_message_window  ]
[tb_start_text mode=1 ]
じゃあ…どうして最初に連絡くれたんですか？[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="2000"  ]
[tb_show_message_window  ]
[chara_mod  name="アオハル"  time="1000"  cross="true"  storage="chara/14/aoharu_backstage-3.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
…わからない。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どうしてこの劇場のドアを開けてくれたんですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
わからない…[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どうして、サブリナに会いたかったんですか？[r]癒してもらいたかったのは本心じゃないんですか？[p]
それは、このままじゃいけないって、あなたが思えたからじゃないですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
アオハルさん…これだけは忘れないでください。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
たしかに、誰しも欠点みたいなところはあります。[r]僕にだって、あなたにだって。[p]
でも、みんな[font color=#FFF100]＜あなた＞[resetfont]に会いたがっている。[p]
僕は今日、＜あなた＞に会いに来ました。[p]
今の[font color=#FFF100]＜そのままのあなた＞[resetfont]に会いたくなったからです。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そして…また会いたいと思ってます。[p]
外で待ってますね。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[chara_hide  name="アオハル"  time="500"  wait="false"  ]
[wait  time="2000"  ]
[playse  volume="70"  time="1000"  buf="3"  storage="front-door-open.mp3"  ]
[place_title text="アオハルの心の世界/n３Ｆ　バックステージ"]

[place_bg storage="aoharu-theater_backstage-10.png"]

[name_clear]

[tb_start_text mode=1 ]
エレベーターのドアは開いていた。[p]
＜エレベーターの人＞が自分を待っていてくれたようだ。[p]
[_tb_end_text]

[place_bg storage="aoharu-theater_backstage-1.png"]

[name_you]

[tb_start_text mode=1 ]
ごめんなさい、待たせちゃって。今日はありがとうございました。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あぁ…良いんだ。[p]
[_tb_end_text]

[place_bg storage="aoharu-theater_elevator-1.png"]

[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu_elevator-1.png"  width="623"  height="933"  left="353"  top="133"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
エレベーター前からでも、アンタの声が聞こえてきたよ。[p]
ありがとな。アイツもわかってる。[p]
きっと…ちょっとずつ良くなるよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
すみません、ちょっと感情的になっちゃって…[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
劇場の玄関ドアが開いていたよ。誰かがアンタ用に開けてくれたんだな。[p]
[_tb_end_text]

[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[name_announce]

[tb_start_text mode=1 ]
本日はご来場、誠にありがとうございました。[p]
予定されていたショーは全て終了いたしました。[r]またのご来場を、心よりお待ちしております。[p]
業務放送です。お客様の御退場です。[r]スタッフ一同は退場口をご案内の上、各階の再施錠をお願い致します。[p]
[_tb_end_text]

[playse  volume="80"  time="0"  buf="2"  storage="elevator-moving.mp3"  ]
[tb_hide_message_window  ]
[quake  time="6000"  count="8"  hmax="2"  wait="false"  vmax="3"  ]
[wait  time="3000"  ]
[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
…やっぱりそうだったのか。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ん…どうした？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
最後にどうしても聞いておきたいことがあります。[p]
この[font color=#FFF100]＜場内放送＞[resetfont]は、誰が喋っているんですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ん？場内放送？[p]
放送は…照明が…いや違うか。[p]
それじゃあ、ステージの奴だろ？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ここに来た時には、彼はショーをずっとやっていた。[r]その時にもエントランスで放送が聞こえました。[p]
彼はパフォーマンスしながら同時に喋れますか？[r]それともあれはあなたが喋っていた？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
俺は放送なんかしないよ、基本的に裏方だしな。[p]
じゃあ…誰だ？[p]
ちょっと待て、急ぎで聞いてみる。一度、エレベーターを停めるぞ。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_elevator-3.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
あ、もしもし？俺だけど…[p]
あぁ…３階の化け物？あぁ、あの野郎はこの人がボコボコにしてたよ…[r]それはいいんだけどさ…[p]
あのさ…この放送やってる奴ってお前か？[p]
いや、俺じゃねぇよ…[p]
照明は違うだろう…あいつ基本的に動かないだろ？[p]
は？お前なんで知らないの？いつもアナウンスを聞いてるだろ？[p]
…。[p]
マジか…じゃあけっこうヤバいかもな…[p]
あのさ、放送設備ってどこ？[p]
…オッケー、３Ｆの音響室だな。[p]
…あの人？目の前いるよ。[p]
…おう、わかった…それしかないな。[p]
それと…避難口開けといてくれ…頼んだよ。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_elevator-1.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
アンタ、悪いんだけどさ…３Ｆの＜音響室＞を見に行ってくれるか？[r]あの部屋に放送設備があるんだ、それが怪しい。[p]
[_tb_end_text]

[playse  volume="100"  time="0"  buf="3"  storage="announce.mp3"  ]
[name_announce]

[tb_start_text mode=1 ]
業務放送です。地下のモーター室で異音が発生しています。[r]エレベータースタッフは、大至急対応をお願いいたします。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_elevator-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
うるせぇ野郎だな…[p]
っていうか、やっぱりそうだ…。[p]
このクソ野郎、俺たちの話を盗み聞きしてやがったんだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
なるほど…それでいつも良いタイミングで邪魔が入っていたのか。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu_elevator-1.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
…アンタ、任せてもいいか？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
３Ｆにお願いします。[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[tb_hide_message_window  ]
[playse  volume="80"  time="0"  buf="2"  storage="elevator-moving.mp3"  ]
[quake  time="6000"  count="8"  hmax="2"  wait="false"  vmax="3"  ]
[wait  time="5000"  ]
[stopse  time="100"  buf="2"  fadeout="true"  ]
[tb_show_message_window  ]
[playse  volume="50"  time="2000"  buf="3"  storage="noise.mp3"  fadein="true"  ]
[name_announce]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[mental_damage value="3"]

[place_title text="アオハルの心の世界/n３Ｆ　バックステージ"]

[playbgm  volume="80"  time="1000"  loop="true"  storage="Creak.mp3"  fadein="true"  ]
[place_bg storage="aoharu-theater_backstage-1.png"]

[stopse  time="1000"  buf="3"  fadeout="true"  ]
[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu_elevator-1.png"  width="655"  height="981"  left="114"  top="141"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
着いたぞ。やっぱりまだヤバい気配がするな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
すぐに終わらせます。音響室はどこに？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
突き当りを左だ。鍵がかかっているが、俺も死力を尽くす。[p]
開けておいてやるよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ありがとうございます。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
それと…あんまりこういうのは伝えないでくれって言われているんだが…[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
俺たちはアンタを信頼している。頼んだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…ありがとうございます。行ってきます。[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
俺は音響室に向かった。まだ終わっていないのだ。[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="1000"  wait="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
行ってしまったか。俺達もそろそろ…[p]
[_tb_end_text]

[tb_hide_message_window  ]
[bg  time="3000"  method="crossfade"  storage="aoharu-theater_backstage-8.png"  ]
[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
（ここはさっきまで閉じていたはずが…エレベーターの人が開けてくれたんだな。）[p]
（よし、行こう。）[p]
[_tb_end_text]

[jump  storage="chapter312.ks"  target="*Soundroom_front"  ]
*retry_soundroom

[cm  ]
[eval exp="f.mental_warning_done = 0"]

[eval exp="f.gameover_retry_id = 312"]

*Soundroom_front

[stopbgm  time="1000"  fadeout="true"  ]
[place_title text="アオハルの心の世界/n３Ｆ　音響室前"]

[playbgm  volume="60"  time="300"  loop="true"  storage="ghost-of-the-singer.mp3"  fadein="true"  ]
[place_bg storage="aoharu-theater_backstage-9.png" dive_gauge="true"]

[name_clear]

[tb_start_text mode=1 ]
ここが音響室だ。[p]
劇場下階の雰囲気と大きく異なり、おぞましい雰囲気に満ちている。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（なんだこの部屋は…おぞましい雰囲気だ。近づくだけで吐きそうになる。）[p]
[_tb_end_text]

[if exp="f.passion <= 56"]

[name_you]

[tb_start_text mode=1 ]
（今まで色々な戦いをしてきたが、ここまでの気配はそうそうなかった…）[p]
（身体が震える…ここはマズいかもな…）[p]
[_tb_end_text]

[mental_damage value="3"]

[endif]

[name_you]

[tb_start_text mode=1 ]
（アオハルさんを苦しめている奴はここにいたのか。）[p]
（クソ…ダイブしっぱなしで精神力も限界が近い。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=4 ]
（こういう時は…）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter312.ks"  size="25"  text="祈っておく"  target="*Prep_prayer"  autopos="true"  ]
[glink  color="black"  storage="chapter312.ks"  size="25"  text="チョコレートを食べる"  target="*Prep_chocolate"  autopos="true"  ]
[glink  color="red"  storage="chapter312.ks"  size="25"  text="突入する"  target="*Prep_enter"  autopos="true"  ]
[s  ]
*Prep_prayer

[name_you]

[tb_start_text mode=1 ]
（こういう時こそ焦ってはダメだ。連戦や苦戦の時こそ祈る。）[p]
（祈りこそが最後の命綱になる。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
主よ感謝します。アオハルさんの心に主が触れて癒してくださいますように。[r]そしてこれからこの戦場へと足を踏み入れます。守ってください。[r]知恵が与えられますように。[p]
イエスの血潮によってこの身を守ってくださいますように。[p]
大事な戦いです。どうか祝福してください。[p]
イエス様の御名のもとに祈ります。アーメン。[p]
[_tb_end_text]

[tb_eval  exp="f.faith+=1"  name="faith"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.empathy+=1"  name="empathy"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.knowledge+=1"  name="knowledge"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.passion+=1"  name="passion"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.spiritual+=1"  name="spiritual"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.occult-=5"  name="occult"  cmd="-="  op="t"  val="5"  val_2="undefined"  ]
[eval exp="f.mental = Math.min(f.mental_max, f.mental + 3)"]

[update_dive_gauge]

[update_mental_warning]

[name_you]

[tb_start_text mode=1 ]
…よし、行くぞ！！[p]
[_tb_end_text]

[jump  storage="chapter312.ks"  target="*Enter"  ]
*Prep_chocolate

[name_you]

[tb_start_text mode=1 ]
（必要なのは集中力だ。それさえあればまだいける。）[p]
（精神を回復させつつ戦うのが長期戦のコツなのだ。）[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
俺はチョコレートを食べた。よく味わい、そして飲み込んだ。[p]
[_tb_end_text]

[eval exp="f.mental = Math.min(f.mental_max, f.mental + 10)"]

[update_dive_gauge]

[update_mental_warning]

[name_you]

[tb_start_text mode=1 ]
（今日のは中にクリームが入っているタイプだったのか。）[p]
（甘い物の中に甘い物が入っているとは…素晴らしい。今後はこれも採用だな。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
よし、行くぞ！！[p]
[_tb_end_text]

[jump  storage="chapter312.ks"  target="*Enter"  ]
*Prep_enter

[name_you]

[tb_start_text mode=1 ]
（もう態勢を整える時間も無い。急いだほうが良いだろう。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
よし、行くぞ！！[p]
[_tb_end_text]

*Enter

[name_clear]

[mental_damage value="5"]

[playse  volume="100"  time="0"  buf="2"  storage="iron-door-open.mp3"  ]
[jump  storage="chapter313.ks"  target=""  ]

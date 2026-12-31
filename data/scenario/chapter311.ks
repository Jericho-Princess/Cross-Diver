[_tb_system_call storage=system/_chapter311.ks]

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

[if exp="f.gameover_retry_id != 310"]

[eval exp="f.mental_warning_done = 0"]

[playse  volume="15"  time="1000"  buf="0"  storage="breathing.mp3"  loop="true"  fadein="true"  ]
[endif]

[eval exp="f.gameover_retry_id = 311"]

[eval exp="f.demon_cutter = 100"]

[place_title text="アオハルの心の世界/n３Ｆ　バックステージ"]

[place_bg storage="aoharu-theater_backstage-7.png" dive_gauge="true"]

[name_clear]

[tb_start_text mode=1 ]
廊下はさっきよりも暗くなっている。[p]
[_tb_end_text]

[playbgm  volume="70"  time="0"  loop="true"  storage="Writhe.mp3"  fadein="false"  ]
[tb_hide_message_window  ]
[chara_show  name="糸切の悪霊"  time="3000"  wait="false"  storage="chara/15/scure-normal.png"  width="724"  height="1087"  left="283"  top="-130"  reflect="false"  ]
[tb_show_message_window  ]
[tb_start_text mode=1 ]
そして、[font color=#FFF100]＜そいつ＞[resetfont]はそこにいた。[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
お前は…？[p]
何があった？見たことない奴がここにいるぞ？[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
それは醜い人型の何かであった。[r]腕部に伸びる触手は常にうねっており、その先端は鋭利な刃物のようであった。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ここを荒らしているのはお前か？[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
荒らしている…か。[p]
俺はここにいる奴を切ってやるだけだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それを荒らしていると言うのでは？[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
いや違う。切ってやるだけだ。あの男にもそうだ。切ってやるだけなんだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（こいつは何を言っているんだ？）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（悪霊との対話。事情を知るのも大事だが、あまり長居はできない。）[p]
（必要ならすぐに戦いを始める。その覚悟が必要だ。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=4 ]
（話をするべきか？それとも戦うか？）
[_tb_end_text]

*talk_a

[wait  time="1250"  ]
[glink  color="black"  storage="chapter311.ks"  size="25"  text="どうしてここにいる？"  target="*talk_a1"  autopos="true"  ]
[glink  color="black"  storage="chapter311.ks"  size="25"  text="何を切っている？"  target="*talk_a2"  autopos="true"  ]
[glink  color="black"  storage="chapter311.ks"  size="25"  text="彼を解放しろ。"  target="*talk_a3"  autopos="true"  ]
[glink  color="red"  storage="chapter311.ks"  size="25"  text="戦いを始める"  target="*battle_start"  autopos="true"  x="0"  y="0"  width=""  height=""  _clickable_img=""  ]
[s  ]
*talk_a1

[mental_damage value="2"]

[name_you]

[tb_start_text mode=1 ]
どうしてこの場所にいる？最初からいたわけじゃないだろう？[p]
[_tb_end_text]

[tb_eval  exp="f.knowledge+=1"  name="knowledge"  cmd="+="  op="t"  val="1"  ]
[tb_eval  exp="f.occult+=1"  name="occult"  cmd="+="  op="t"  val="1"  ]
[name_scure]

[tb_start_text mode=1 ]
ただ呼ばれたのだ。それで切っているのだ。切るものがあるなら切ってやる。[p]
そうだ、お前のことも切ってやろう。切ってやる。切ってやる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
呼ばれた？アオハルさんにか？[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
アオハル？あいつも切ってやるからな。切ってやる。切ってやる。切ってやる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…？[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*talk_b"  ]
*talk_a2

[mental_damage value="2"]

[name_you]

[tb_start_text mode=1 ]
切ってやるとか言っているようだが、何を切るつもりだ？[p]
[_tb_end_text]

[tb_eval  exp="f.occult+=1"  name="occult"  cmd="+="  op="t"  val="1"  ]
[name_scure]

[tb_start_text mode=1 ]
へへ、あの男を切ってやる。喉元を切ってやるんだ。切ってやるからな？[r]切ってやる。切ってやる。切ってやる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
お前が彼を切りつけているのか？それで彼の人格がバラバラになってしまったのか？[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
人格？いや…あいつを切ってやるさ。[p]
そうだ！！お前のことも切ってやるからな。切ってやる。切ってやる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（…？）[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*talk_b"  ]
*talk_a3

[mental_damage value="2"]

[name_you]

[tb_start_text mode=1 ]
お前は彼と関係ない。彼を解放しろ。[p]
[_tb_end_text]

[tb_eval  exp="f.faith+=1"  name="faith"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[name_scure]

[tb_start_text mode=1 ]
俺はここを切ってやるために来た。[p]
そうだ、あいつも切ってやろうか？それがいいな。よし、切ってやる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…？[p]
そういう話はしていない、ここから出ていけと言っているのがわからないのか？[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
出ていく？出てから切ればいいのか？ここにいる奴を切ってやればいいんだな？[r]よし、切ってやるか。そうだ、切ってやれ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（こいつ、何を言っているんだ？）[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*talk_b"  ]
*talk_b

[wait  time="1250"  ]
[glink  color="black"  storage="chapter311.ks"  size="25"  text="いつからここにいる？"  target="*talk_b1"  autopos="true"  ]
[glink  color="black"  storage="chapter311.ks"  size="25"  text="舞台袖の鏡を割った？"  target="*talk_b2"  autopos="true"  ]
[glink  color="black"  storage="chapter311.ks"  size="25"  text="下の階には行かないの？"  target="*talk_b3"  autopos="true"  ]
[glink  color="red"  storage="chapter311.ks"  size="25"  text="戦いを始める"  target="*battle_start"  autopos="true"  x="0"  y="0"  width=""  height=""  _clickable_img=""  ]
[s  ]
*talk_b1

[mental_damage value="2"]

[name_you]

[tb_start_text mode=1 ]
お前はいつからここにいる？[p]
[_tb_end_text]

[tb_eval  exp="f.knowledge+=1"  name="knowledge"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.occult+=1"  name="occult"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[name_scure]

[tb_start_text mode=1 ]
呼ばれたその日からだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それはいつだ？[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
部屋にいる女の顔だ。声がした時だ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
女？ここに女性はいなかったはずが？外の世界の話か？[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
いや違う。まだ声は聞こえるからな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（…？）[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*talk_c"  ]
*talk_b2

[mental_damage value="2"]

[name_you]

[tb_start_text mode=1 ]
ステージ横の鏡が割れていた。あれはお前が割ったのか？[r]他にも何かを壊しているのか？[p]
[_tb_end_text]

[tb_eval  exp="f.knowledge+=1"  name="knowledge"  cmd="+="  op="t"  val="1"  ]
[tb_eval  exp="f.occult+=1"  name="occult"  cmd="+="  op="t"  val="1"  ]
[name_scure]

[tb_start_text mode=1 ]
鏡…その鏡はどこにある？[p]
そうだ、それも切ってやろう。そうだな、それがいい。[r]切ってやる。切ってやる。切ってやる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
場所も知らないのか？お前が割ったと思っていたが…[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
いや、それも後で切ってやる。切ってやる。切ってやる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（こいつ、舞台袖の鏡のことは知らないのか？）[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*talk_c"  ]
*talk_b3

[mental_damage value="2"]

[name_you]

[tb_start_text mode=1 ]
切りたいものがそんなにあるなら、下の階に行ってみれば良いだろう？[r]何故行かない？施錠されていても、お前なら鍵を壊せたはずだ。[p]
[_tb_end_text]

[tb_eval  exp="f.knowledge+=1"  name="knowledge"  cmd="+="  op="t"  val="1"  ]
[tb_eval  exp="f.occult+=1"  name="occult"  cmd="+="  op="t"  val="1"  ]
[name_scure]

[tb_start_text mode=1 ]
下の階か…[p]
良いだろう、そこも切ってやる。切ってやる。切ってやる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それとも…この階に留まる理由があるのか？[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
この階を切ってやるのが俺だ。下の階は…いつか切ってやるさ。[r]そうだな、切ってやらなくては。切ってやる。切ってやる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（下の階を認知しているが、そこには行かないようだ。何か理由があるのか？）[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*talk_c"  ]
*talk_c

[wait  time="1250"  ]
[glink  color="black"  storage="chapter311.ks"  size="25"  text="お前の名前は？"  target="*talk_c1"  autopos="true"  ]
[glink  color="black"  storage="chapter311.ks"  size="25"  text="アオハルとどんな会話をしている？"  target="*talk_c2"  autopos="true"  ]
[if exp="f.spiritual >= 29"]

[glink  color="black"  storage="chapter311.ks"  size="25"  text="誰の指示で動いている？"  target="*talk_c3"  autopos="true"  ]
[else]

[glink  color="gray"  storage="chapter311.ks"  size="25"  text="？？？"  target=""  autopos="true"  name="ch311_locked"  ]
[iscript]
TYRANO.kag.layer.getFreeLayer().find(".ch311_locked")
.css("pointer-events", "none")
.attr({"aria-disabled": "true", "tabindex": "-1"})
.off("click");
[endscript]

[endif]

[glink  color="red"  storage="chapter311.ks"  size="25"  text="戦いを始める"  target="*battle_start"  autopos="true"  x="0"  y="0"  width=""  height=""  _clickable_img=""  ]
[s  ]
*talk_c1

[mental_damage value="2"]

[name_you]

[tb_start_text mode=1 ]
悪霊よ、お前の名は？[p]
[_tb_end_text]

[tb_eval  exp="f.occult+=1"  name="occult"  cmd="+="  op="t"  val="1"  ]
[name_scure]

[tb_start_text mode=1 ]
名は[font color=#FFF100]＜スキュール＞[resetfont]。糸を切り解す者の名はスキュールだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
自分の名前ぐらいは言えるようだな。覚えておこう。[p]
それじゃあ…もういいか？[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*battle_start"  ]
*talk_c2

[mental_damage value="2"]

[name_you]

[tb_start_text mode=1 ]
お前はあまり喋りが得意なタイプではないようだが、彼とどんな会話を？[p]
[_tb_end_text]

[tb_eval  exp="f.knowledge+=1"  name="knowledge"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.occult+=1"  name="occult"  cmd="+="  op="t"  val="1"  ]
[name_scure]

[tb_start_text mode=1 ]
彼？あの男か。あいつも切ってやらなくてはいけないな。切ってやる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
お前はそこまで会話をしていないのか？[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
対話なぞいらん。恐怖を与えるだけだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
なるほど…なんとなくだが[font color=#FFF100]＜タネ＞[resetfont]がわかったよ、ありがとう。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*battle_start"  ]
*talk_c3

[mental_damage value="2"]

[name_clear]

[tb_start_text mode=1 ]
不思議な感覚が自分の中に走った。少しだけだが、本質が見えてきたような気がしてきたのだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
お前もしかして…自分の意志でここに来たわけじゃないのか？[r]誰かの指示で動いているのか？[p]
[_tb_end_text]

[tb_eval  exp="f.spiritual+=2"  name="spiritual"  cmd="+="  op="t"  val="2"  val_2="undefined"  ]
[tb_eval  exp="f.occult+=1"  name="occult"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[name_scure]

[tb_start_text mode=1 ]
俺はこの場所で恐怖を与えるのだ。苦痛それ自体は、音の者から来るのだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
音？そういう奴がいるのか？そいつは何をしている？[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
道を阻むのだ。魂の救いへの道だ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（音の者か…もしかして＜アレ＞のことか？）[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*battle_start"  ]
*battle_start

[name_you]

[tb_start_text mode=1 ]
悪霊よ、お前との会話は終わりだ。戦いを始めよう。[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
俺と戦う気か？じゃあ、お前も切ってやろう。そこを動くなよ？[r]その首を切ってやるからな。[p]
切ってやる。切ってやる。切ってやる。切ってやる。[p]
[_tb_end_text]

[playbgm  volume="65"  time="0"  loop="true"  storage="Dangerous-scene.mp3"  fadein="true"  ]
[mental_damage value="3"]

*logos1

[set_bad_choice_color]

[name_scure]

[tb_start_text mode=4 ]
俺が切ってやる。人の傷は癒えない。俺が切ってやるからだ。
[_tb_end_text]

[wait  time="4000"  ]
[logos_timer_start storage="chapter311.ks" target="*logos1_timeout" duration="30000"]

[if exp="tf.bad_choice_color == 'blue'"]

[glink  color="blue"  storage="chapter311.ks"  size="25"  text="信仰の盾があれば、悪霊の攻撃は防げる。"  target="*logos1_a"  autopos="true"  ]
[else]

[glink  color="black"  storage="chapter311.ks"  size="25"  text="信仰の盾があれば、悪霊の攻撃は防げる。"  target="*logos1_a"  autopos="true"  ]
[endif]

[glink  color="black"  storage="chapter311.ks"  size="25"  text="神は人の心を癒し、その傷を包む。"  target="*logos1_b"  autopos="true"  ]
[glink  color="black"  storage="chapter311.ks"  size="25"  text="傷ついても、それで終わりではない。"  target="*logos1_c"  autopos="true"  ]
[s  ]
*logos1_timeout

[logos_timer_stop]

[cm  ]
[mental_damage value="13"]

[name_system]

[tb_start_text mode=1 ]
あなたは恐れに飲まれてしまった。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*logos2"  ]
*logos1_a

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
信仰の大盾を取りなさい。[r]それによって悪い者が放つ火矢を、みな消すことができます。[r]新約聖書 エペソ人への手紙 ６：１６ にそう書いてある。[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
信仰の大盾か…あいつにそんなものは無かったはずだ？[p]
無いなら良いな？あいつを切ってやる。切ってやる。切ってやる。[p]
[_tb_end_text]

[playse  volume="50"  time="0"  buf="4"  storage="slash.mp3"  loop="false"  ]
[mental_damage value="7"]

[jump  storage="chapter311.ks"  target="*logos2"  ]
*logos1_b

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
主は心の打ち砕かれた者をいやし 彼らの傷を包む。[r]旧約聖書 詩編 １４７：３ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[tb_eval  exp="f.demon_cutter-=30"  name="demon_cutter"  cmd="-="  op="t"  val="30"  val_2="undefined"  ]
[chara_mod  name="糸切の悪霊"  time="200"  cross="true"  storage="chara/15/scure-raged.png"  ]
[name_scure]

[tb_start_text mode=1 ]
ふざけるな！！それならば、また切ってやるだけだ！！[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が大きく弱まった。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*logos2"  ]
*logos1_c

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
わたしたちは倒されても、滅びない。[r]新約聖書 コリント人への第二の手紙 ４：８～９ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[tb_eval  exp="f.demon_cutter-=15"  name="demon_cutter"  cmd="-="  op="t"  val="15"  val_2="undefined"  ]
[name_scure]

[tb_start_text mode=1 ]
そいつは…切ってもまだ立ってくれるのか。それは助かるな。[r]じゃあ、また切ってやるのが良いだろう。それが良いな。切ってやる。切ってやる。[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が少し弱まった。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*logos2"  ]
*logos2

[chara_mod  name="糸切の悪霊"  time="200"  cross="true"  storage="chara/15/scure-normal.png"  ]
[mental_damage value="3"]

[set_bad_choice_color]

[name_scure]

[tb_start_text mode=4 ]
人間は肉の生き物だ。我々に対抗する術はない。
[_tb_end_text]

[wait  time="4000"  ]
[logos_timer_start storage="chapter311.ks" target="*logos2_timeout" duration="30000"]

[glink  color="black"  storage="chapter311.ks"  size="25"  text="弱いときにも、御霊が助けてくださる。"  target="*logos2_a"  autopos="true"  ]
[if exp="tf.bad_choice_color == 'blue'"]

[glink  color="blue"  storage="chapter311.ks"  size="25"  text="救いは決まっている。抵抗の必要は無い。"  target="*logos2_b"  autopos="true"  ]
[else]

[glink  color="black"  storage="chapter311.ks"  size="25"  text="救いは決まっている。抵抗の必要は無い。"  target="*logos2_b"  autopos="true"  ]
[endif]

[glink  color="black"  storage="chapter311.ks"  size="25"  text="神に従い、悪魔に立ち向かうことはできる。"  target="*logos2_c"  autopos="true"  ]
[s  ]
*logos2_timeout

[logos_timer_stop]

[cm  ]
[mental_damage value="10"]

[name_system]

[tb_start_text mode=1 ]
あなたは恐れに飲まれてしまった。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*logos3"  ]
*logos2_a

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
どう祈ればいいかもわからないとき、御霊は弱い私たちを助けてくださる。[r]新約聖書 ローマ人への手紙 ８：２６ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[tb_eval  exp="f.demon_cutter-=15"  name="demon_cutter"  cmd="-="  op="t"  val="15"  val_2="undefined"  ]
[name_scure]

[tb_start_text mode=1 ]
神の霊が来るだと？それならあの男とお前を急いで切ってやらなくてはな。[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が少し弱まった。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*logos3"  ]
*logos2_b

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
どんな人も神様に救われることが決まっている。[r]お前が何をしようと変えることはできない。[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
そうか。それならもっと深く切ってやろう。悲鳴を響かせろ。[p]
[_tb_end_text]

[playse  volume="50"  time="0"  buf="4"  storage="slash.mp3"  loop="false"  ]
[mental_damage value="7"]

[jump  storage="chapter311.ks"  target="*logos3"  ]
*logos2_c

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
神に従いなさい。そして、悪魔に立ち向かいなさい。[r]そうすれば、悪魔はあなたがたから逃げ去ります。[r]新約聖書 ヤコブの手紙 ４：７ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[chara_mod  name="糸切の悪霊"  time="200"  cross="true"  storage="chara/15/scure-raged.png"  ]
[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[tb_eval  exp="f.demon_cutter-=30"  name="demon_cutter"  cmd="-="  op="t"  val="30"  val_2="undefined"  ]
[name_scure]

[tb_start_text mode=1 ]
逃げるのは貴様らだ！！全て切ってやるからな！！[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が大きく弱まった。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*logos3"  ]
*logos3

[chara_mod  name="糸切の悪霊"  time="200"  cross="true"  storage="chara/15/scure-raged.png"  ]
[set_bad_choice_color]

[name_scure]

[tb_start_text mode=4 ]
俺は神と同等の切る存在だ。だから弱者を切って、その心を切っても良いのだ。
[_tb_end_text]

[wait  time="4000"  ]
[logos_timer_start storage="chapter311.ks" target="*logos3_timeout" duration="30000"]

[glink  color="black"  storage="chapter311.ks"  size="25"  text="神ならば人の心を切らない。"  target="*logos3_a"  autopos="true"  ]
[if exp="tf.bad_choice_color == 'blue'"]

[glink  color="blue"  storage="chapter311.ks"  size="25"  text="悪魔では人を傷つけられない。"  target="*logos3_b"  autopos="true"  ]
[else]

[glink  color="black"  storage="chapter311.ks"  size="25"  text="悪魔では人を傷つけられない。"  target="*logos3_b"  autopos="true"  ]
[endif]

[glink  color="black"  storage="chapter311.ks"  size="25"  text="そもそも彼は弱者ではない。"  target="*logos3_c"  autopos="true"  ]
[s  ]
*logos3_timeout

[logos_timer_stop]

[cm  ]
[mental_damage value="10"]

[name_system]

[tb_start_text mode=1 ]
あなたは恐れに飲まれてしまった。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*logos4"  ]
*logos3_a

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
彼はいたんだ葦（あし）を折ることもなく、くすぶる燈心を消すこともない。[r]新約聖書 マタイによる福音書 １２：２０ にそう書いてある。[p]
神は人の心を切らない。やはり、お前は神にはなれない。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[tb_eval  exp="f.demon_cutter-=20"  name="demon_cutter"  cmd="-="  op="t"  val="20"  val_2="undefined"  ]
[name_scure]

[tb_start_text mode=1 ]
神は切るのだ！！切るが神なのだ！！切ってやるのだ！！[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が弱まった。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*logos4"  ]
*logos3_b

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
お前は非力な悪魔だ。悪魔では人を傷つけられない。[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
良いだろう！！今ここで切ってやる。それが良いな。切ってやる！！[p]
[_tb_end_text]

[playse  volume="50"  time="0"  buf="4"  storage="slash.mp3"  loop="false"  ]
[mental_damage value="7"]

[jump  storage="chapter311.ks"  target="*logos4"  ]
*logos3_c

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
彼は弱者ではない。本当の彼の心はとても強いものだ。[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
それは俺が切って決めることだ。俺があいつを切ってやる。切ってやる。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*logos4"  ]
*logos4

[chara_mod  name="糸切の悪霊"  time="200"  cross="true"  storage="chara/15/scure-raged.png"  ]
[set_bad_choice_color]

[name_scure]

[tb_start_text mode=4 ]
こいつは俺が切り続ける！！誰もこいつには味方をしない！！
[_tb_end_text]

[wait  time="4000"  ]
[logos_timer_start storage="chapter311.ks" target="*logos4_timeout" duration="30000"]

[glink  color="black"  storage="chapter311.ks"  size="25"  text="お前が切り続けられるのも、いつか終わる。"  target="*logos4_a"  autopos="true"  ]
[glink  color="black"  storage="chapter311.ks"  size="25"  text="神は世の終わりまで共にいる。"  target="*logos4_b"  autopos="true"  ]
[if exp="tf.bad_choice_color == 'blue'"]

[glink  color="blue"  storage="chapter311.ks"  size="25"  text="自分の苦しみは、自分で背負うしかない。"  target="*logos4_c"  autopos="true"  ]
[else]

[glink  color="black"  storage="chapter311.ks"  size="25"  text="自分の苦しみは、自分で背負うしかない。"  target="*logos4_c"  autopos="true"  ]
[endif]

[s  ]
*logos4_timeout

[logos_timer_stop]

[cm  ]
[mental_damage value="15"]

[name_system]

[tb_start_text mode=1 ]
あなたは恐れに飲まれてしまった。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*logos_result"  ]
*logos4_a

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
お前が切り続けられるのも、いつか終わる。[p]
彼らを惑わした悪魔は火と硫黄との池に投げ込まれた。[r]そこは獣も偽預言者もいる所で、彼らは永遠に昼も夜も苦しみを受ける。[r]新約聖書 ヨハネの黙示録 ２０：１０ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[tb_eval  exp="f.demon_cutter-=20"  name="demon_cutter"  cmd="-="  op="t"  val="20"  val_2="undefined"  ]
[name_scure]

[tb_start_text mode=1 ]
ならばあの男も道連れだ！！そしてお前もここで切ってやる！！[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が大きく弱まった。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*logos_result"  ]
*logos4_b

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
見よ、わたしは世の終りまで、いつもあなたがたと共にいるのである。[r]新約聖書 マタイによる福音書 ２８：２０ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[tb_eval  exp="f.demon_cutter-=50"  name="demon_cutter"  cmd="-="  op="t"  val="50"  val_2="undefined"  ]
[name_scure]

[tb_start_text mode=1 ]
こいつは俺が切ってやる！！こいつは俺が切ってやる！！[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が大きく弱まった。[p]
[_tb_end_text]

[jump  storage="chapter311.ks"  target="*logos_result"  ]
*logos4_c

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
人はそれぞれ、自分の荷を負うものだ。[r]新約聖書 ガラテヤの信徒への手紙 ６：５ にそう書いてある。[p]
アオハルさんも、自分で乗り越えることができる。[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
そうか。お前もあいつの味方をしないのか。[r]じゃあ、切ってやるからな。そうだ、それが良い！！[p]
切ってやる。切ってやる。切ってやる。[p]
[_tb_end_text]

[mental_damage value="7"]

[jump  storage="chapter311.ks"  target="*logos_result"  ]
*logos_result

[if exp="f.demon_cutter <= 0"]

[jump  storage="chapter311.ks"  target="*logos_win"  ]
[endif]

*logos_lose

[chara_mod  name="糸切の悪霊"  time="200"  cross="true"  storage="chara/15/scure-normal.png"  ]
[name_scure]

[tb_start_text mode=1 ]
どうやらお前はここに相応しくないようだな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いや、まだだ！！[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
無駄だ。お前をこれからどうしてやるべきか…[p]
そうだ！！切ってやることにしよう！！それが良い。[p]
切ってやる。切ってやる。切ってやる。切ってやる。切ってやる。切ってやる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そ、そんなバカな…ありえない…[p]
[_tb_end_text]

[chara_hide  name="糸切の悪霊"  time="1000"  wait="false"  pos_mode="true"  ]
[chara_show  name="糸切の悪霊"  time="1000"  wait="false"  storage="chara/15/scure-normal.png"  width="1306"  height="1961"  left="10"  top="-371"  reflect="false"  ]
[name_clear]

[tb_start_text mode=1 ]
奴がゆっくりと近づいてくる。[p]
[_tb_end_text]

[name_scure]

[tb_start_text mode=1 ]
フハハハハ…まずはその眼から切ってやろうか！！[p]
[_tb_end_text]

[tb_hide_message_window  ]
[playse  volume="60"  time="0"  buf="4"  storage="whip.mp3"  ]
[wait  time="1800"  ]
[playse  volume="100"  time="0"  buf="4"  storage="slash.mp3"  loop="false"  ]
[mental_damage value="999"]

*logos_win

[name_you]

[tb_start_text mode=1 ]
お前が触れてよいものは、ここには存在しない！！[p]
お前との話はもう終わりだ！！イエスの御名によって命じる。ここから立ち去れ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[stopbgm  time="1000"  fadeout="true"  ]
[chara_mod  name="糸切の悪霊"  time="200"  cross="true"  storage="chara/15/scure-defeated.png"  ]
[name_scure]

[tb_start_text mode=1 ]
あぐ…切って…まだ…終わっ…[p]
[_tb_end_text]

[chara_hide  name="糸切の悪霊"  time="5000"  wait="false"  ]
[wait  time="1000"  ]
[playse  volume="100"  time="500"  buf="3"  storage="wind-blowing.mp3"  fadein="true"  loop="true"  ]
[name_clear]

[tb_start_text mode=1 ]
糸切の悪霊は塵になって消えていく。[p]
廊下に風が吹いた。[p]
そして風は、その塵をどこかに連れて行った。[p]
[_tb_end_text]

[stopse  time="2000"  buf="0"  fadeout="true"  ]
[bg  time="1000"  method="crossfade"  storage="aoharu-theater_backstage-5.png"  ]
[name_you]

[tb_start_text mode=1 ]
終わったか、楽屋に戻ろう。[p]
アオハルさんに会わなくては…[p]
[_tb_end_text]

[stopse  time="1000"  buf="3"  fadeout="true"  ]
[jump  storage="chapter312.ks"  target=""  ]

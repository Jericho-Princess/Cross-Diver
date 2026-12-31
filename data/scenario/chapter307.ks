[_tb_system_call storage=system/_chapter307.ks]

[call  storage="system/_chapter_init.ks"  target=""  ]
[if exp="f.ch304_destination === 1"]

[jump  storage="chapter307.ks"  target="*Museum"  ]
[elsif exp="f.ch304_destination === 2"]

[jump  storage="chapter307.ks"  target="*Dawns"  ]
[elsif exp="f.ch304_destination === 3"]

[jump  storage="chapter307.ks"  target="*Park"  ]
[endif]

*Question

[if exp="typeof f.mental_max === 'undefined'"]

[new_game_init]

[endif]

[place_bg storage="room205.png"]

[name_you]

[tb_start_text mode=4 ]
（理由はわからないが記憶が曖昧だ…今日行く場所はどこだっけ？）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter307.ks"  size="25"  text="美術館の特別展示&nbsp;～自分じゃない自分展～"  target="*Q1"  ]
[glink  color="black"  storage="chapter307.ks"  size="25"  text="チフユのお店&nbsp;＜Dawn's&nbsp;Side＞"  target="*Q2"  ]
[glink  color="black"  storage="chapter307.ks"  size="25"  text="＜祈りの丘＞公園"  target="*Q3"  ]
[s  ]
*Q1

[eval exp="f.ch304_destination = 1"]

[jump  storage="chapter307.ks"  target="*Museum"  ]
*Q2

[eval exp="f.ch304_destination = 2"]

[jump  storage="chapter307.ks"  target="*Dawns"  ]
*Q3

[eval exp="f.ch304_destination = 3"]

[jump  storage="chapter307.ks"  target="*Park"  ]
*Museum

[place_title text="聖見アートミュージアム"]

[playbgm  volume="70"  time="1000"  loop="true"  storage="town_square.mp3"  fadein="true"  ]
[place_bg storage="museum-1.png"]

[name_you]

[tb_start_text mode=1 ]
（今日はちゃんと遅刻もせず、そして迷わずに来れたな。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（アオハルさんはどこに…）[p]
[_tb_end_text]

[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu-3.png"  width="693"  height="1044"  left="309"  top="68"  reflect="false"  ]
[name_you]

[tb_start_text mode=1 ]
（あ、いた。彼の髪色は遠くからでも目立つな。）[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
あ、いたいた！！今日はよろしくね、来てくれて、ホントありがとね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いえいえ、こっちも楽しみにしてました。[p]
今日はこの…[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そう！！アートミュージアムだよ。ずっと前から見たかった展示会があるんだよね。[r]早速見に行こうよ。[p]
Ｄ展示場だってさ。あ、チケットは買わなくていいよ。[r]もう２人分のチケットを買ってるからさ。[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
俺は何度もお礼を言いながら、そのミュージアムに入っていった。[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[place_title text="ミュージアム Ｄ展示場"]

[playbgm  volume="50"  time="2000"  loop="true"  storage="the-cursed-music-box.mp3"  fadein="true"  ]
[place_bg storage="museum-2.png"]

[name_clear]

[tb_start_text mode=1 ]
聖見アートミュージアム特別展示会 [font color=#FFF100]＜自分でない自分 展＞[resetfont]だ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（なんだこの展示会は…）[p]
（こういう陰鬱というか、ダークな雰囲気の物は人気になりやすいようだな。）[p]
（アオハルさんもこういうのが好きなのか？）[p]
[_tb_end_text]

[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu-2.png"  width="642"  height="965"  left="320"  top="103"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
良い雰囲気だね。楽しみにしてたのよね、これ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（こういうのが好きなようだ…。）[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[name_clear]

[tb_start_text mode=1 ]
中に進んでみると、やはり暗い雰囲気であった。[r]そこにはオブジェや絵画、不思議な人形まで展示されているようだ。[p]
そして、最初に俺の目に留まった絵は…[p]
[_tb_end_text]

[tb_hide_message_window  ]
[tb_image_show  time="1000"  storage="default/item-frame.png"  width="665"  height="665"  x="327"  y="18"  _clickable_img=""  name="img_66"  ]
[tb_image_show  time="500"  storage="default/art-1.png"  width="352"  height="522"  x="484"  y="103"  _clickable_img=""  name="img_67"  ]
[wait  time="3000"  ]
[tb_show_message_window  ]
[name_clear]

[tb_start_text mode=1 ]
[font color=#FFF100]＜漏出＞[resetfont][r]嘆く人が描かれた絵画だ。その人の顔や記憶が痛みと共に溶け出しているようである。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（肉体的というより、精神的な痛みが描かれた絵だ。）[p]
（かなり痛々しい絵だ。今日は嫌な夢を見るかもしれないな。）[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
はぇ～…[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
アオハルさんはこの絵画を楽しんでいるようだ。[p]
[_tb_end_text]

[tb_image_hide  time="500"  ]
[tb_hide_message_window  ]
[tb_image_show  time="1000"  storage="default/item-frame.png"  width="665"  height="665"  x="327"  y="18"  _clickable_img=""  name="img_80"  ]
[tb_image_show  time="500"  storage="default/art-2.png"  width="394"  height="586"  x="461"  y="74"  _clickable_img=""  name="img_81"  ]
[wait  time="3000"  ]
[tb_show_message_window  ]
[name_clear]

[tb_start_text mode=1 ]
[font color=#FFF100]＜壊れちゃった＞[resetfont][r]等身大の女の子の球体関節人形。頭部が大きく割れており、中の空洞が見えている。[r]空洞の中に眼球パーツが転がっている。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（うぇ…作者はどうしてこんなものを作ったんだ？悪霊に攻撃されてるのか？）[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
わぁ…すごいや、これ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（この作品がすごいということは同意できるな。）[p]
[_tb_end_text]

[tb_image_hide  time="500"  ]
[tb_hide_message_window  ]
[tb_image_show  time="1000"  storage="default/item-frame-wide.png"  width="1209"  height="680"  x="37"  y="18"  _clickable_img=""  name="img_94"  ]
[tb_image_show  time="500"  storage="default/art-3.png"  width="713"  height="475"  x="272"  y="139"  _clickable_img="museum-2.png"  name="img_95"  ]
[wait  time="3000"  ]
[tb_show_message_window  ]
[name_clear]

[tb_start_text mode=1 ]
[font color=#FFF100]＜自責＞[resetfont][r]絵画に割れた鏡が貼りつけられており、様々な別の自分がいる。[r]その自分は本当の自分を責めている。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（自分に責められているのか、それとも自分のような何かに責められているのか…。）[p]
（いずれにせよ、痛々しい絵だ。）[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あぁ…やっぱそうだよなぁ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（なんか納得してる…。）[p]
[_tb_end_text]

[tb_image_hide  time="500"  ]
[name_clear]

[tb_start_text mode=1 ]
自分達はそのまま全ての展示を見て回った。[r]様々な作品が脳裏に焼き付いてしまった。今日は安眠できそうにない。[p]
[_tb_end_text]

[place_bg storage="museum-1.png"]

[playbgm  volume="70"  time="1000"  loop="true"  storage="town_square.mp3"  fadein="true"  ]
[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu-2.png"  width="750"  height="1127"  left="309"  top="68"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
いやぁ、すごかったね！！どうだった？あんまりこういうの好きじゃない感じ？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=4 ]
そうですね、こういうのは…
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter307.ks"  size="25"  text="こういうのは＜好き＞です。"  target="*Museum_like"  ]
[glink  color="black"  storage="chapter307.ks"  size="25"  text="こういうのは＜苦手＞だな。"  target="*Museum_dislike"  ]
[s  ]
*Museum_like

[name_you]

[tb_start_text mode=1 ]
（せっかく誘ってくれたのだから、悪く言えないな。それっぽく返事しておこう。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
こういうのは好きですね。人間の本質？みたいなのを表していて、面白かったです。[p]
[_tb_end_text]

[tb_eval  exp="f.empathy+=1"  name="empathy"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[heart_open_notice]

[name_aoharu]

[tb_start_text mode=1 ]
あ、ホント！？誘って良かった〜。[p]
今度さ、また違う場所なんだけどさ、こういう展示あるからさ、絶対誘うね！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
は、はい…ありがとうございます。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
もっと激しめのやつがさ、商店街の奥の方にあるんだよね！！[r]今度そこに行こうね！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（また商店街か…やっぱりあの場所はおかしいな。）[p]
[_tb_end_text]

[jump  storage="chapter307.ks"  target="*Museum_common"  ]
*Museum_dislike

[name_you]

[tb_start_text mode=1 ]
こういうのは…ちょっと苦手ですね。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あ、そうだったの！？ごめんね！！それなら次回は明るめ系のヤツで行こうね！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（この美術館で他にも展示は何種類かあったと思うが…）[p]
（自分はダーク系が好きそうだと思われたのかな？）[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
自分じゃない自分か…。[p]
こういう現象？状況とかさ、他の人がなってたりするのを見たことある？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…あります。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="100"  cross="true"  storage="chara/14/aoharu-5.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
そっか。それなら、よくわかるんだね。[p]
[_tb_end_text]

*Museum_common

[name_you]

[tb_start_text mode=1 ]
アオハルさんはこういう作品に共感したりしますか？[r]なんか納得してるような雰囲気でしたけど…[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-3.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
え？あ、そうか…そうだね。[p]
変な話なんだけどね…[p]
もし、自分がもう１人いたら…[r]どんな声をかけてくれるかなって、思うことがよくあってさ。[p]
で、そう思ってたらさ…[r]なりたかった自分が自分の中で産まれて、それが大きくなっていって…[p]
俺のROOTSのチャット書き込みを見たことある…よね？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
見たことあります。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-5.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
そうだよな。[p]
あの時、アンタのそのＩＤが出ていたな。[p]
厳密にはアンタの物ではないが…今はそれでもいい気もする。[r]あの時は驚かせてすまなかった。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
…あ、ごめんね！？[p]
なんかさ、ゆっくり話したい気分になっちゃう時があってさ、ごめんね？[r]時々＜喋り＞がこうなっちゃうんだよね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そうだ！！午後はさ、お散歩でもどう？[p]
海辺のさ、良い散歩道があるんだよ、そこで話しながらさ、過ごしてみない？[r]それとも、もう帰っちゃう感じ？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あ、そうですね。じゃあ、コーヒーでも飲み歩きしながら過ごしましょうか。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-1.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
ありがとう、君を誘って良かったよ。[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[jump  storage="chapter308.ks"  target=""  ]
*Dawns

[place_title text="Dawn's Side"]

[playbgm  volume="50"  time="2500"  loop="true"  storage="smores.mp3"  fadein="true"  ]
[place_bg storage="arcade-chifuyu.png"]

[name_you]

[tb_start_text mode=1 ]
（集合時刻１５分前。今回は迷わずに来れたようだ。）[p]
（それにしても、またこのお店に来ることになるとは…）[p]
（アオハルさんはチフユさんと仲が良かったのだろうか。）[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
アオハルさんはすでに店内にいるようだ。彼も集合時刻より早く来ていたみたいだ。[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="0"  storage="front-door-open.mp3"  ]
[place_bg storage="dawns-side-aoharu-0.png"]

[name_chifuyu]

[tb_start_text mode=1 ]
あ、ほら来たよ。アオハルさんの新しいお友達さんが。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
お邪魔します。アオハルさんも来るの早いですね。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
この人は集合１時間前から来てるのよ。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ちょっとそれ言わないで～。[p]
まぁ、とりあえずゆっくりしようよ。[p]
[_tb_end_text]

[name_clear]

[place_bg storage="dawns-side-aoharu-1.png"]

[tb_start_text mode=1 ]
俺はアオハルさんの隣に座った。[p]
すると、チフユさんがすぐに紅茶を出してくれた。種類まではわかりそうにない。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
アオハルさんはここによく来るのですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
時々ね。ここに来ると落ち着くんだよね、チフユさんもいるし。[p]
[_tb_end_text]

[place_bg storage="dawns-side-aoharu-4.png"]

[name_chifuyu]

[tb_start_text mode=1 ]
時々？すっかり常連さんじゃない？[p]
この人はここでよく[font color=#FFF100]＜心のセラピー＞[resetfont]を受けてるのよ。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あれ良いよね。[p]
[_tb_end_text]

[place_bg storage="dawns-side-aoharu-1.png"]

[tb_start_text mode=1 ]
あ、そうだ！！君もやってもらったら？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
その心のセラピーってやつを？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
セラピーには色々あるけど、さっきまでやってたのはその１つ、夢占いよ。[r]さっきアオハルさんの見た夢でやってたのよ。[p]
知ってる？全ての夢にはちゃんとした意味があるのよ。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
人に言われてみてさ、それでけっこう新しい気付きとか発見が見つかるんだよね！！[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
で、やってみる？有料だけどね、お菓子もついてくるよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（占いか…）[p]
[_tb_end_text]

[name_bible]

[tb_start_text mode=1 ]
旧約聖書 申命記 １８：１０～１２[r]あなたの中に、自分の息子や娘を火にくぐらせる者、占い師、卜占する者、[r]まじない師、呪術師、呪文を唱える者、口寄せ、霊媒、[r]死者に伺いを立てる者などがいてはならない。[p]
旧約聖書 申命記 １８：１０～１２[r]これらのことを行う者をすべて、主は忌み嫌われる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（たしか聖書ではそういうのは避けた方が良いと明言されていたはずだ。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=4 ]
（今回は…）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter307.ks"  size="25"  text="占ってほしいです。"  target="*Dawns_yes"  ]
[glink  color="black"  storage="chapter307.ks"  size="25"  text="やめておきます。"  target="*Dawns_no"  ]
[s  ]
*Dawns_yes

[tb_eval  exp="f.faith-=3"  name="faith"  cmd="-="  op="t"  val="3"  val_2="undefined"  ]
[tb_eval  exp="f.occult+=4"  name="occult"  cmd="+="  op="t"  val="4"  val_2="undefined"  ]
[name_you]

[tb_start_text mode=1 ]
（こんなものは所詮、話題作り程度のお遊びだ。）[p]
（変にハマって信じなければ、信仰上は問題ない…と思う。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それじゃあ、ちょっとだけやってもらいましょうか。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
それじゃあ、聞かせて。[p]
最近、どんな夢を見ている？[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
俺は今朝見た夢をチフユさんに説明した。あの霧の中の夢だ。[p]
[_tb_end_text]

[bg  time="1000"  method="fadeIn"  storage="dream.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
聞いた感じ、なんか不気味な夢だね。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
なるほど…山羊と衝突したのね。[p]
ねぇ、教えて。それはどんな色だった？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そいつの色？色か…[p]
たしか、黒だった気がする。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
黒い山羊…戻れない霧の中…ね。[p]
あなたは命を落としかけた、つまり…死にかけた経験がある？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…１度だけある。高校生の頃に１度だけ。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
なるほど…その時にあっち側に引っ張られたのね。[p]
でも、＜その人＞に助けられて戻ってきた。＜呼吸の方法＞を手土産にね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
呼吸…そうだ。たしかそんなことを言っていた。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
なるほど…だいたいわかったわ。[p]
その人はもう一度、あなたにそのやり方を教えようとしているのかもね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どうして？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
さぁ？あなたの中で必要になってきたからかな？[r]もしくは、あなたがそれを思い出したからかな？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
必要な時が来た…か。[p]
なるほど。たしかにそうかもな。参考にしておこう。[p]
[_tb_end_text]

[tb_eval  exp="f.spiritual+=2"  name="spiritual"  cmd="+="  op="t"  val="2"  val_2="undefined"  ]
[tb_eval  exp="f.passion+=1"  name="passion"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[name_aoharu]

[tb_start_text mode=1 ]
なんだか難しそうな話だね。それで納得できたの？すごいね。[p]
[_tb_end_text]

[place_bg storage="dawns-side-aoharu-1.png"]

[name_chifuyu]

[tb_start_text mode=1 ]
夢からわかることはだいたいそんな感じね。[p]
はい、お菓子どうぞ。[p]
[_tb_end_text]

[tb_image_show  time="1000"  storage="default/item-frame.png"  width="425"  height="425"  x="814"  y="93"  _clickable_img="dawns-side-aoharu-1.png"  name="img_263"  ]
[tb_image_show  time="500"  storage="default/mini-cake.png"  width="256"  height="380"  x="902"  y="110"  _clickable_img=""  name="img_264"  ]
[name_clear]

[tb_start_text mode=1 ]
俺は出されたミニケーキを１口で食べながら、思いを巡らせた。[p]
[_tb_end_text]

[tb_image_hide  time="500"  ]
[jump  storage="chapter307.ks"  target="*Dawns_common"  ]
*Dawns_no

[tb_eval  exp="f.faith+=2"  name="faith"  cmd="+="  op="t"  val="2"  val_2="undefined"  ]
[tb_eval  exp="f.occult-=2"  name="occult"  cmd="-="  op="t"  val="2"  val_2="undefined"  ]
[name_you]

[tb_start_text mode=1 ]
（何がきっかけで信仰のつまずきになるかは予想できない。）[p]
（危うきに近寄らずで、避けた方が良いだろう。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あ、いや、占いはあまり興味ないですね。聖書的にもアレだし。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
あらあら、それは失礼したわ。ごめんね、忘れて。[p]
別のサービスにする？ネイルは…やらないよね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それじゃあ、そのお菓子を単品で注文してもいいですか？[p]
その…生チョコのてりー…ぬ？を１つ。メニューにある消しゴムみたいな形のやつ。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
生チョコのテリーヌね。あと、テリーヌはだいたいこういう形だから覚えといてね。[p]
[_tb_end_text]

[tb_image_show  time="1000"  storage="default/item-frame.png"  width="425"  height="425"  x="814"  y="93"  _clickable_img="dawns-side-aoharu-1.png"  name="img_282"  ]
[tb_image_show  time="500"  storage="default/chocolate-terrine.png"  width="270"  height="402"  x="894"  y="91"  _clickable_img=""  name="img_283"  ]
[name_clear]

[tb_start_text mode=1 ]
目の前に四角い生チョコの塊が出された。テリーヌはケーキと何が違うのか。[r]とりあえず食べてみよう。[p]
[_tb_end_text]

[wait  time="1500"  ]
[name_you]

[tb_start_text mode=1 ]
（うん、普通の美味しいケーキだ。）[p]
（テリーヌは四角いケーキのことらしい。覚えておこう。）[p]
[_tb_end_text]

[tb_image_hide  time="500"  ]
[name_aoharu]

[tb_start_text mode=1 ]
君、けっこう甘党なんだね。[p]
今度はスイーツのお店に誘うよ。安くて美味しい場所があるからさ。[p]
[_tb_end_text]

*Dawns_common

[place_bg storage="dawns-side-aoharu-1.png"]

[name_you]

[tb_start_text mode=1 ]
それで…アオハルさんはどうしてこの店に通っているのですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
う～ん、そうだね…平穏かな？[p]
たまにさ…やっぱりざわつくんだよね、心が。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
不安になるということ？[p]
[_tb_end_text]

[place_bg storage="dawns-side-aoharu-2.png"]

[name_aoharu]

[tb_start_text mode=1 ]
なんか…自分がなりたい物と、今の自分がすごく遠く感じてさ。[r]あんな性格だったら、あの場面もうまくやれてたかな？とか、[r]もっとこうだったら、あの人に見捨てられずに済んだかな？とかさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
みんなそれぞれ個性があって、それでいいんじゃないですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
個性ね…あれもこれもできないってのが個性か…なんか嫌だなぁ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
前に見たのも立派なパフォーマンスでしたし、他にもできることがあるはずですよ。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
いや…もっと改善できる。[p]
不要な部分は捨てて…自分が変われば、もっと、必ず。[p]
もっと…必ず。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[place_bg storage="dawns-side-aoharu-3.png"]

[tb_start_text mode=1 ]
あ、そうだ！！[p]
新しいアロマキャンドルが入荷したの。ちょっと感想を聞かせてもらっても良い？[p]
[_tb_end_text]

[place_bg storage="dawns-side-aoharu-4.png"]

[name_aoharu]

[tb_start_text mode=1 ]
あぁ、良いですね！！今度のはどんなヤツですか？前のやつも良い香りでしたよね！！[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
俺たちはそのまま、このお店でともに時間を過ごした。[p]
[_tb_end_text]

[place_bg storage="dawns-side-1.png"]

[chara_show  name="チフユ"  time="1000"  wait="true"  storage="chara/13/chifuyu-1.png"  width="713"  height="1071"  left="282"  top="62"  reflect="false"  ]
[name_chifuyu]

[tb_start_text mode=1 ]
ごめんなさい…ちょっとお腹空いてきたわ。[p]
お昼休憩もらっても良い？今日ヨーグルトしか食べてないの。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そっか、そんな時間だもんね。[p]
じゃあ午後はさ、ご飯でも食べたりさ、お散歩でもどう？[r]海辺に良い散歩道があるんだよ。[p]
どうかな？それとも、もう帰っちゃう感じ？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それも良いですね。それじゃあ、コーヒーでも飲み歩きながら過ごしましょうか。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ホント！？嬉しいよ、誘って良かった。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[chara_hide  name="チフユ"  time="1000"  wait="true"  pos_mode="true"  ]
[playse  volume="100"  time="1000"  buf="0"  storage="front-door-open.mp3"  ]
[place_bg storage="arcade-chifuyu.png"]

[chara_show  name="チフユ"  time="1000"  wait="true"  storage="chara/13/chifuyu-1.png"  width="822"  height="1235"  left="247"  top="63"  reflect="false"  ]
[tb_show_message_window  ]
[name_clear]

[tb_start_text mode=1 ]
帰り際、チフユさんが近づいてきた。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
今日はありがとね。アオハルさんとのデート、楽しんでね。[p]
それと…今日はちょっと危ないかもよ？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
危ない？何が？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
アオハルさんよ。さっきもちょっと怪しかった。[p]
[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-4.png"  ]
[tb_start_text mode=1 ]
彼は考え込むと、ちょっと人が変わっちゃうみたいなのよね。[r]そういう周期かも？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そうだな。でも、自分に何ができるかはわからないな。[p]
[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-2.png"  ]
[name_chifuyu]

[tb_start_text mode=1 ]
何かあったらすぐ教えて。私もできることはするからさ。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あれ？何の話？もうちょっと話していく？午後もここに来たいの？[r]それじゃあ…お昼ご飯はこの辺だとどこか良い場所は…[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あ、いや、すぐに行きます。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
行ってらっしゃい。２人とも楽しんで来てね。[p]
[_tb_end_text]

[chara_hide  name="チフユ"  time="1000"  wait="true"  pos_mode="true"  ]
[jump  storage="chapter308.ks"  target=""  ]
*Park

[place_title text="＜祈りの丘＞公園"]

[playbgm  volume="60"  time="2000"  loop="true"  storage="town_square.mp3"  fadein="true"  ]
[place_bg storage="prayers-park_entrance-noon.png"]

[name_clear]

[tb_start_text mode=1 ]
＜祈りの丘＞ 公園だ。[r]昨日、アオハルさんが提示した選択肢の１つだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（どうして彼はこの場所を提示してくれたのだろうか？）[p]
（何か思い入れのある場所なのだろうか。）[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
アオハルさんはすぐに見つかった。あの髪色は遠くからでも目立っていた。[p]
[_tb_end_text]

[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu-2.png"  width="714"  height="1073"  left="304"  top="74"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
お、早いじゃん！！天気よくて良かったね。[r]この場所来たことある？良い場所でしょ？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
何度か来たことがありますね。大事な話をするには良い場所です。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="600"  cross="true"  storage="chara/14/aoharu-1.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
はは、やっぱそうなんだ！！僕にとってもここは大事な場所だよ。[p]
やっぱりクリスチャンの人ってさ、この場所で大事な話をするの？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（クリスチャンの人？）[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
そういえば…コタニもこの場所をよく使っているとか言っていたはずだ。[r]だとすると、やっぱりそういう場所なのかもしれない。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
クリスチャンの人がここを使う？そのイメージはどこから？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ちょっと前にさ、遠くからこの街にやってきた人がいてね…[p]
あ、１回あっちのベンチに座ろうか。[p]
[_tb_end_text]

[place_bg storage="prayers-park-noon.png"]

[name_you]

[tb_start_text mode=1 ]
遠くから来た人…＜Sabrina109＞ですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
いや、その人とはまた違うんだよ。＜預言の男の人＞だよ。[r]かっこいいイケメンの人でさ、色々と言い当ててくるんだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（預言の人…そんな人がこの街にいたのか。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
その人のこと、詳しく聞いても良いですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あぁ、良いよ。[p]
でさ…１回、座ろうか。[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[name_clear]

[tb_start_text mode=1 ]
俺たちは近くのあのベンチに座った。[p]
[_tb_end_text]

[place_bg storage="prayers-park-aoharu-1.png"]

[name_you]

[tb_start_text mode=1 ]
それで…その預言の人とは今でも交流が？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
いや、会ったのは２回ぐらいで、ゆっくり話したのは１回だけだったよ。[r]忙しいのか、色々な教会とかのイベントに呼ばれてた人だったしね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（預言のミニストリーをしている人間がこの街にもいたのか。）[p]
（色々と呼ばれるってことは、ちゃんとした人なのかもしれない。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
その人とは、どんな話をしたんですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
最初に言われたのが、[font color=#FFF100]＜救い主＞[resetfont]がやってくるって言われたよ。[r]キリストの神様のことかな？僕を解放？してくれるらしい。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
えっ？それは普通にすごい。とても良いことですよ。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
それと…整理しないといけないってさ。[p]
[font color=#FFF100]＜そういう出会い＞[resetfont]が自分の所に来るから場所を用意しておけ、だって。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
何を整理？将来設計とか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そんな感じなのかも？[p]
ただ、そこには辛い感情が伴うかもしれない、ってさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
辛い感情…何かを手放す時って、けっこう辛いこともありますよね。[p]
でも、人って意外と、何も持ってなくてもうまくいくような気がします。[r]最近は色々あって、そんなことを学べた気がします。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
最近？けっこうタイムリーなんだね。[p]
ってことは、やっぱり君と会えたのは偶然じゃないのかもしれないね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
＜導き＞…ですかね。[p]
他にはどんなことを話しました？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
それがさ、ビックリしたのがさ、[r]＜お前はもっと人を大事にしろや＞ってさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ははは、その人はそんな喋り方なんですね。[r]でもアオハルさんには優しいイメージがありますけどね。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そう？ありがとね。[p]
僕はけっこう、出会いとか一期一会とかをすごく大事にしたいと思ってる。[p]
その人から見て僕に価値が無くたって、[r]僕から見たらその人は立派で大事な１人だもんね。[r]お客さんとか昔のバンド仲間とか、チフユさんとか、そして君とかさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どんな意図で言ったんでしょうね、その預言の人。[p]
[_tb_end_text]

[place_bg storage="prayers-park-aoharu-2.png"]

[name_aoharu]

[tb_start_text mode=1 ]
僕は…大事にしてるんだけどね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
昔のバンド仲間がいたってことは…バンドをやってたんですか？[p]
[_tb_end_text]

[place_bg storage="prayers-park-aoharu-1.png"]

[name_aoharu]

[tb_start_text mode=1 ]
あ、意外でしょ？今はほとんど活動してないけどさ、みんなが若かった頃ね。[p]
[font color=#FFF100]＜ギルマンズ＞[resetfont]って名前のバンド組んでたんだよ。[r]リーダーが良い人でさ、仲良かったんだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
アオハルさんの担当はドラム？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あれ？これ言ったっけ？[p]
そうドラムだよ、またやりたいね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
またやったら良いじゃないですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
いや…みんな仕事で遠くに行ったり結婚したり、離婚してノイローゼになったりでさ…[r]ちょっと厳しいかもね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
リーダーの人とは仲が良かったんじゃ？まだ交流は？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そいつが離婚してノイローゼになったんだよ。[r]バンドマンの癖に浮気もせず、家庭にも問題が無かったのにね。子供もいたかな？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（この街はみんな大変そうだな。）[p]
[_tb_end_text]

[place_bg storage="prayers-park-aoharu-2.png"]

[name_aoharu]

[tb_start_text mode=1 ]
みんな僕のこと…覚えてるかな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
忘れたりはしないでしょう？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
そうかな…だってあの預言の人だって、１回しか喋ってないよ？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
あのさ…[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="3000"  ]
[tb_show_message_window  ]
[tb_start_text mode=1 ]
今まで会った人のことを全部覚えてる？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=4 ]
（今まで会った人のことを…）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter307.ks"  size="25"  text="ちゃんと覚えている"  target="*Park_remember"  ]
[glink  color="black"  storage="chapter307.ks"  size="25"  text="思い出せない人も多いかも"  target="*Park_forget"  ]
[s  ]
*Park_remember

[name_you]

[tb_start_text mode=1 ]
だいたい覚えていますよ。忘れかけても、会えば思い出せることも多いですし。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
会えば思い出す。そういうのもあるかもね。[p]
でも…思い出せない人ってきっといるよ。[p]
髪を赤く染めて目立つようにしても、忘れられていたことも多かった。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
アオハルさんはけっこう記憶に残る方じゃないですか？[r]パフォーマーで、見た人の思い出になることも少なくないんじゃ？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…そうだといいね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
もし思い出せなくても、その出来事が無くなるわけじゃない。[r]記憶よりも心で残ることもあります。[p]
[_tb_end_text]

[tb_eval  exp="f.empathy+=2"  name="empathy"  cmd="+="  op="t"  val="2"  val_2="undefined"  ]
[tb_eval  exp="f.passion+=2"  name="passion"  cmd="+="  op="t"  val="2"  val_2="undefined"  ]
[name_aoharu]

[tb_start_text mode=1 ]
良いこと言うね。[p]
[_tb_end_text]

[heart_open_notice]

[place_bg storage="prayers-park-aoharu-1.png"]

[tb_start_text mode=1 ]
…その言葉は忘れないようにしよう。ありがとう。[p]
[_tb_end_text]

[jump  storage="chapter307.ks"  target="*Park_common"  ]
*Park_forget

[name_you]

[tb_start_text mode=1 ]
全てを記憶することは決してできません。思い出せない人もきっといますね。[p]
[_tb_end_text]

[tb_eval  exp="f.empathy-=2"  name="empathy"  cmd="-="  op="t"  val="2"  val_2="undefined"  ]
[name_aoharu]

[tb_start_text mode=1 ]
忘れられた時ってさ、その人はどこに行くと思う？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どこに…どういうことですか？[p]
[_tb_end_text]

[place_bg storage="prayers-park-aoharu-1.png"]

[name_aoharu]

[tb_start_text mode=1 ]
あぁ…わかんないや。ごめんね、変な質問しちゃって？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
もしかして…人から忘れられることを怖く感じたりしますか？[p]
[_tb_end_text]

[place_bg storage="prayers-park-aoharu-2.png"]

[name_aoharu]

[tb_start_text mode=1 ]
いや、そんなことは…あ…どうだろう…[p]
そうかも…いや、きっとそうなんだろうね。[p]
でも、これは仕方ないことだからね。[p]
[_tb_end_text]

*Park_common

[place_bg storage="prayers-park-aoharu-1.png"]

[name_aoharu]

[tb_start_text mode=1 ]
そうだな…午後は海辺で散歩でもどう？[p]
なんだか…もう少しだけ、君と話してみたいと思ったんだ。それとも午後は忙しい？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
海辺で散歩ですか、良いですね。あそこでコーヒーでも飲み歩きしましょう。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
うん、ありがとう。[p]
やっぱり君なのかもしれないね。[p]
[_tb_end_text]

[jump  storage="chapter308.ks"  target=""  ]

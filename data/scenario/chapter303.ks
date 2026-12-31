[_tb_system_call storage=system/_chapter303.ks]

[call  storage="system/_chapter_init.ks"  target=""  ]
[eval exp="f.ch303_questions = 0"]

[place_title text="Dawn’s Side"]

[playbgm  volume="50"  time="2500"  loop="true"  storage="smores.mp3"  fadein="true"  ]
[place_bg storage="dawns-side-1.png"]

[name_clear]

[tb_start_text mode=1 ]
ここが彼女のお店、[font color=#FFF100] ＜Dawn's Side（ドーンズ・サイド）＞[resetfont]だ。[r]直訳して＜夜明けの領域＞と言ったところか？[p]
喫茶店？のような店舗だが、奇妙なグッズも並んでいる。[r]どうやら普通のカフェではないようだ。[p]
[_tb_end_text]

[chara_show  name="チフユ"  storage="chara/13/chifuyu-2.png"  width="813"  height="1219"  left="252"  top="56"  time="1000"  wait="true"  reflect="false"  ]
[name_someone]

[tb_start_text mode=1 ]
良いお店でしょ？さぁ、カウンター席に座って。[r]今ちょうどお客さんがいないから、よかったわ。[p]
紅茶のフレーバーで好みは？アレルギーとか、宗教的に飲めないものとかは？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いや、何でもいい。オススメで頼む。[p]
[_tb_end_text]

[chara_hide  name="チフユ"  time="1000"  wait="true"  pos_mode="true"  ]
[name_clear]

[tb_start_text mode=1 ]
あまり見たことがないタイプのカフェだった。[r]それでも、たしかに落ち着いた良い雰囲気であった。[p]
[_tb_end_text]

[place_bg storage="dawns-side-2.png"]

[name_clear]

[tb_start_text mode=1 ]
しばらくして、紅茶が出てきた。[p]
それはピンク色で豊かな花のような香りがしていた。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いただきます。[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
甘い香りが広がり、ほんの少しの苦みが味わい深い。[r]さっぱりとした味だった。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
この紅茶…甘い香りがすごいですね。[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
ふふっ、何の匂いだと思う？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（これが良い香りだとはわかるが、何の匂いかまではわからない。）[p]
[_tb_end_text]

[tb_start_text mode=4 ]
（この匂いと似ているものは…）
[_tb_end_text]

[wait  time="1000"  ]
[glink  color="black"  storage="chapter303.ks"  size="25"  text="熟した桃とリンゴ"  target="*chifuyu_tea_a"  ]
[glink  color="black"  storage="chapter303.ks"  size="25"  text="バラの花とハーブ"  target="*chifuyu_tea_b"  ]
[glink  color="black"  storage="chapter303.ks"  size="25"  text="ちょっと良い入浴剤"  target="*chifuyu_tea_c"  ]
[s  ]
*chifuyu_tea_a

[name_you]

[tb_start_text mode=1 ]
これは熟した桃と…あとリンゴとかじゃないですか？[p]
[_tb_end_text]

[tb_eval  exp="f.knowledge+=2"  name="knowledge"  cmd="+="  op="t"  val="2"  val_2="undefined"  ]
[place_bg storage="dawns-side-3.png"]

[name_someone]

[tb_start_text mode=1 ]
え！？すごい！！よくわかるね！？なんで！？[p]
びっくりしちゃって、大きい声出しちゃったわ！！[p]
[_tb_end_text]

[place_bg storage="dawns-side-2.png"]

[name_someone]

[tb_start_text mode=1 ]
じゃなくて…悪くないセンスね、気に入ったわ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
たまたま当たっただけですよ。[p]
（これは味よりも香りを楽しむタイプの紅茶だな。）[p]
（あまり飲み慣れていないタイプだ。）[p]
[_tb_end_text]

[jump  storage="chapter303.ks"  target="*chifuyu_tea_common"  ]
*chifuyu_tea_b

[name_you]

[tb_start_text mode=1 ]
バラの花とかハーブ…ですか？[p]
[_tb_end_text]

[tb_eval  exp="f.spiritual+=1"  name="spiritual"  cmd="+="  op="t"  val="1"  val_2="undefined"  ]
[tb_eval  exp="f.knowledge-=1"  name="knowledge"  cmd="-="  op="t"  val="1"  val_2="undefined"  ]
[name_someone]

[tb_start_text mode=1 ]
たしかにバラのエッセンスも入ってるわね。[r]でも、それだけじゃないわ。[p]
うまく混ざることで、そこに調和が生まれる。人も紅茶もそうなのよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（あまり味がわからなかった。こういうオシャレな飲み物は慣れていないな。）[p]
（それにしても何の香りだったんだ？）[p]
[_tb_end_text]

[jump  storage="chapter303.ks"  target="*chifuyu_tea_common"  ]
*chifuyu_tea_c

[name_you]

[tb_start_text mode=1 ]
入浴剤？？？[p]
[_tb_end_text]

[tb_eval  exp="f.knowledge-=2"  name="knowledge"  cmd="-="  op="t"  val="2"  val_2="undefined"  ]
[stopbgm  time="1000"  ]
[place_bg storage="dawns-side-3.png"]

[name_someone]

[tb_start_text mode=1 ]
はぇっ！？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あ、いや、香りが…[p]
[_tb_end_text]

[place_bg storage="dawns-side-4.png"]

[name_someone]

[tb_start_text mode=1 ]
え？あぁ、香りが…そ、そうね。[p]
あのピンクの個包装のね、すごい泡が出るやつね。[p]
[_tb_end_text]

[playbgm  volume="50"  time="1000"  loop="true"  storage="smores.mp3"  fadein="true"  ]
[name_you]

[tb_start_text mode=1 ]
…すいません、あんまり詳しくなくて。[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
あ、いやいや。そ、そうよね、男の人って、そうだよね。[p]
[_tb_end_text]

[jump  storage="chapter303.ks"  target="*chifuyu_tea_common"  ]
*chifuyu_tea_common

[name_you]

[tb_start_text mode=1 ]
（でも良い紅茶だ。この甘い香りと苦み。チョコレートと一緒に食べたいものだ。）[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
この商店街エリアにもまだ隠れた穴場スポットがたくさんあるのかもしれない。[r]今日はここに来れて良かった。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
…それより聞きたいことがある。[p]
[_tb_end_text]

[name_someone]

[tb_start_text mode=1 ]
あなた、完全に忘れてたでしょ？まぁいいや。[p]
[_tb_end_text]

[place_bg storage="dawns-side-2.png"]

[name_chifuyu]

[tb_start_text mode=1 ]
私は[font color=#FFF100] ＜チフユ＞[resetfont]。このお店のオーナーよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ここの店長なのか。それじゃあ内装も自分で？[r]少し変わった雰囲気の喫茶店だな。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
ここは喫茶店でもあるけど、それがメインではないわ。[p]
ここはね、＜平穏＞を売っているお店なの。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
平穏？ってことは、あの展示されているアロマ？とかも売っているのか？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
そうね。ここではアロマや、人生相談、サイコセラピーに瞑想トレーニングとか、[r]あと夢占いとか色々やってるわ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（なるほど。カフェというよりはカウンセリングスペースなんだな。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（この店も気になるが、それより聞きたいことがいくつかある。）[p]
[_tb_end_text]

[tb_start_text mode=4 ]
（俺が知りたいのは…）
[_tb_end_text]

[wait  time="1000"  ]
*ch303_questions

[if exp="f.ch303_questions === 3"]

[jump  target="*ch303_leave"  storage=""  ]
[endif]

[name_clear]

[if exp="(f.ch303_questions & 1) === 0"]

[glink  color="black"  size="25"  text="チフユの人を見抜く力について"  target="*ch303_perception"  ]
[endif]

[if exp="(f.ch303_questions & 2) === 0"]

[glink  color="black"  size="25"  text="使命を持って街に来た人について"  target="*ch303_predecessor"  ]
[endif]

[s  ]
*ch303_perception

[eval exp="f.ch303_questions = f.ch303_questions | 1"]

[name_you]

[tb_start_text mode=1 ]
さっき店の前で、俺のことが何かわかったような口ぶりだったな。[p]
どうやってやった？ 何か…そういう技術があるのか？[p]
[_tb_end_text]

[chara_mod  name="チフユ"  storage="chara/13/chifuyu-4.png"  time="200"  cross="true"  ]
[place_bg storage="dawns-side-5.png"]

[name_chifuyu]

[tb_start_text mode=1 ]
別にそういう技術体系がないわけじゃないけど…[p]
なんていうかな…基本的には認知することよね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
何を？[p]
[_tb_end_text]

[place_bg storage="dawns-side-2.png"]

[name_chifuyu]

[tb_start_text mode=1 ]
人の本質、霊って言えば通じる？それとも魂？[r]とにかくそれと、その人の肉体がイコールではないということを認知することね。[p]
ここに存在している人はこの世界に生きているでしょ？[r]物質的に言えば、肉体を経由して外界と干渉し、そしてお互いを隔離し合っている。[r]それが１つであることを維持する為にね。[p]
そしてその人の本質も、それ以外の領域で干渉し合っているの。[r]しかし、ここに隔離とか距離の概念は無い。肉体とは違うルールがあるからね。[p]
それが霊的領域…そういえば理解してもらえるかしら？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
難しく、そして根拠のない話だ…。[p]
しかし、もしそれがそうだとして、それがどう人を見抜く力につながる？[p]
[_tb_end_text]

[place_bg storage="dawns-side-5.png"]

[name_chifuyu]

[tb_start_text mode=1 ]
私たちはお互いに肉体では離れていても、[r]その霊の領域ではかなり密接に繋がっていることもあるのよ。[p]
きっとそこにも距離や、もしかしたら時間とかも存在していないのかもね。[r]だから離れていても、自分と繋がっているはずの物を感知できる。[p]
[_tb_end_text]

[place_bg storage="dawns-side-2.png"]

[tb_start_text mode=1 ]
そんなところかな？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
少しオカルト寄りな話だな。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
そうかもね。不都合なら忘れてくれても構わないわ。[p]
[_tb_end_text]

[jump  target="*ch303_questions"  storage=""  ]
*ch303_predecessor

[eval exp="f.ch303_questions = f.ch303_questions | 2"]

[name_you]

[tb_start_text mode=1 ]
（この人にSabrina109のことを聞けるかもしれないな。）[p]
[_tb_end_text]

[tb_start_text mode=1 ]
使命を持ってこの街に来る人間が過去にいたか？ [r]もし他にも知っているなら教えてほしい。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
使命、ミッション、天命、いろんな表現をしながら、誰かがこの街にやってくる。[r]珍しいことじゃない、よくあることよ。[p]
…それがあなたが探している人かどうかはわからない。[p]
ちなみに誰か特定の人物を探している？私が知ってる人かも？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ある人物を探している。俺は霊的な解放運動の為にここに遣わされている。[r]でも、どうやら俺が初めてじゃないらしい。[p]
[_tb_end_text]

[tb_image_show  time="0"  storage="default/item-frame.png"  width="424"  height="424"  x="818"  y="60"  _clickable_img=""  name="img_144"  ]
[tb_image_show  time="1000"  storage="default/phone1-1.png"  width="212"  height="377"  x="923"  y="91"  _clickable_img=""  name="img_145"  ]
[name_clear]

[tb_start_text mode=1 ]
俺は端末を見せた。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
俺と同じ目的でこの街に来た前任者がいたらしいんだ。[p]
この端末とSabrina109のＩＤを持っていたこと、[r]今は行方不明になっていること以外わからない。[r]何か知っているか？[p]
[_tb_end_text]

[tb_image_hide  time="1000"  ]
[place_bg storage="dawns-side-5.png"]

[name_chifuyu]

[tb_start_text mode=1 ]
そうね…そっちサイドの事情はあまり詳しくないけど…[p]
それ、女の子用の端末…今はあなたが使ってるのね。[p]
前任者か…あの預言をやってた人かな？[p]
違う、あれは男だったね…。[p]
女の人でがんばってた子…ずっと前に海沿いでキリスト教の伝道してた子かな？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
伝道していた？その子はどんな感じだった？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
遠いところからやってきた子だったはず。[p]
その女の子は癒しの能力、そっちで言う賜物？があるとか言われてたかな？[r]鬱とか色んな中毒とかを治せるって、少し有名だったかも。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（聞いた感じは教会的な癒しのミニストリーだ。もしかしたらそいつが…？）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
今どこにいるか知っているか？誰かから話を聞いたりは？[p]
[_tb_end_text]

[name_chifuyu]

[place_bg storage="dawns-side-2.png"]

[tb_start_text mode=1 ]
さぁね。どこに行ったかまではさっぱり。今は行方不明だっけ？[p]
でもさ、ああやって派手にやってると、内外に敵を作るからね。[r]それで自粛しちゃったのかもね？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
自粛か。ありえないことはないかもな。[p]
（内外に敵…人はいつも、そうなってしまうからな。）[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
本格的な人探しなら探偵とかに…[p]
あ、いや…アイツは絶対ダメだわ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
探偵…？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
ううん…それで何の話だっけ？[p]
[_tb_end_text]

[jump  target="*ch303_questions"  storage=""  ]
*ch303_leave

[chara_mod  name="チフユ"  storage="chara/13/chifuyu-1.png"  time="200"  cross="true"  ]
[name_chifuyu]

[tb_start_text mode=1 ]
それより、私から質問してもいい？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
何でも聞いてくれ。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
あなたは今日、何をしに商店街に来たの？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
やばい！！完全に忘れていた！！[p]
今は何時だ！？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
１７：３０ よ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
商店街内の広場への行き方を教えてくれ。[r]＜Tri-Heads＞っていうＩＤのやつから呼ばれたんだ。[p]
[_tb_end_text]

[place_bg storage="dawns-side-5.png"]

[name_chifuyu]

[tb_start_text mode=1 ]
とらいへっず…？[p]
[_tb_end_text]

[place_bg storage="dawns-side-2.png"]

[tb_start_text mode=1 ]
あ、[font color=#FFF100] ＜アオハル＞[resetfont]さんね。[r]ストリートパフォーマーで、このお店にもよく来る人よ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
アオハルさん？どんな人？もしかして危ない人間だったり？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
危ないっていうよりも、危なっかしい人…かな？[r]でも、とっても優しくて可愛い人よ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そうか…広場へはどう行けばいい？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
あの人のパフォーマンスに招待されたのね？[p]
広場へは店を出て、右に真っ直ぐ進む。[r]照明のある十字路を、また右に曲がってまっすぐ。それで行ける。[p]
[font color=#FFF100] ＜あおぞら広場＞[resetfont]だっけ？たしかそんな名前よ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
わかりました、ありがとうございます。俺はもう行かないと。[p]
それと、紅茶ごちそうさまでした。次は料金払います。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
また来てくれるの？嬉しいわ。[p]
それじゃあ…あとでメッセージ送るわ、＜Sabrina109＞さん。[r]平穏が欲しくなったら、いつでも来てね。[p]
[_tb_end_text]

[place_title text="商店街"]

[place_bg storage="arcade-chifuyu.png"]

[chara_show  name="チフユ"  storage="chara/13/chifuyu-1.png"  width="678"  height="1019"  left="289"  top="81"  time="1000"  wait="true"  reflect="false"  ]
[name_chifuyu]

[tb_start_text mode=1 ]
それと…あのさ…[p]
あなた、もしかして[font color=#FFF100] ＜ダイブ＞[resetfont]とかするの？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…！！[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
ダイブ？それともシフトって言うタイプの人？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
ダイブ…俺はそう呼んでいる。[p]
[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-2.png"  ]
[name_chifuyu]

[tb_start_text mode=1 ]
やっぱり…あなたもそうなのね。[p]
[_tb_end_text]

[chara_mod  name="チフユ"  time="200"  cross="true"  storage="chara/13/chifuyu-1.png"  ]
[tb_start_text mode=1 ]
でもこれだけは言っておくわ。[p]
ダイブで解決できる問題もあるかもしれない。それもとっても大事なことだと思う。[p]
でもね、それだけで解決しない問題も多くあるのよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
まぁ、あなたはちゃんとその事を理解しているだろうけどね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ダイブのこと…知っているのか？[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
詳しくはないけどね。アステリアとかでそういった話がたまに…[p]
[_tb_end_text]

[chara_mod  name="チフユ"  storage="chara/13/chifuyu-2.png"  time="200"  cross="true"  ]
[tb_start_text mode=1 ]
あ！！ほらほら、時間ないんじゃないの？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そうだな、もう行かないと。[p]
[_tb_end_text]

[name_chifuyu]

[tb_start_text mode=1 ]
それじゃあ、がんばってね。＜ダイバー＞さん♪[p]
[_tb_end_text]

[name_clear]

[chara_hide  name="チフユ"  time="600"  wait="true"  ]
[place_bg storage="arcade-crossroad.png"]

[name_you]

[tb_start_text mode=1 ]
（チフユさんか…彼女はダイブのことをどこで知ったんだろうか。）[p]
（これを知っている人間なんかほとんどいないはずだ。）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（アステリア？がどうとか言っていたが…何の話だ？）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（それよりもどうやってそのことを見抜いたんだ？彼女も何かそういった能力が？）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（今は考えても何もわからない。とにかく今は急いで広場へ行かなくては。）[p]
[_tb_end_text]

[jump  storage="chapter304.ks"  target=""  ]

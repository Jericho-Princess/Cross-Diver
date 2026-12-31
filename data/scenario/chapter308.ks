[_tb_system_call storage=system/_chapter308.ks]

[call  storage="system/_chapter_init.ks"  target=""  ]
[place_title text="海辺の散歩道"]

[playbgm  volume="60"  time="1500"  loop="true"  storage="Seaside_Muse.mp3"  fadein="true"  ]
[place_bg storage="seaside.png"]

[name_clear]

[tb_start_text mode=1 ]
海辺の散歩道に到着した。この場所は今日も賑わっているようだ。[p]
[_tb_end_text]

[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu-2.png"  width="600"  height="903"  left="373"  top="125"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
いや～、ここはやっぱり良いね。[p]
コーヒーもおかわり欲しくなったら遠慮なく言ってね！[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
俺はアオハルさんからご馳走されたコーヒーを片手に歩いていた。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
この場所にはよく来るんですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
最近は来てないかな…。[p]
でも、大事な考え事をするときはよくここに来るよ。[r]この場所は落ち着いて考え事できるよね～。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
たしかにこの場所は良さそうですね。どんなことを考えたりします？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-1.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
考え事というよりも相談かな？なんていうか自分と会話してる感じ？[r]悩みとか気になったことを仮想の自分と相談してるんだよ。[r]自問自答みたいな感じだよね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
仮想の自分…ですか？[p]
話し相手も自分なら、何を考えているかは話さずとも分かるのでは？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
最初はそうだったんだけどね。[p]
[_tb_end_text]

[tb_start_text mode=1 ]
でもね…なんか、ちょっとずつその仮想の自分に＜味付け＞がされてきちゃってさ…[p]
気が付いたら、喋り方や考え方も変わってきてるような感じがしてさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それは大変だったり辛く感じるようなこと…なんですか？[r]あまり想像ができないですけど…[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
いやいや、退屈しなくて助かるよ。[p]
落ち込んだりした時でもさ、みんな励ましたり、アイデア出し合ったりしてくれて、[r]それで生きていけるようなこともあるんだよね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
なるほど…？？？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ってことは…あのROOTSの書き込みも？[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
俺が質問をしようとしたその時、遠くから声がした。[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="1000"  wait="true"  pos_mode="true"  ]
[name_unknown]

[tb_start_text mode=1 ]
聖見のみなさま、こんにちは、良い天気ですね。[p]
みなさま神様のことを考えたことはありますか？[r]イエスキリストという方をご存じでしょうか？[r]この人はあなたの…[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
その声がする方へ２人で近づいてみることにした。[p]
[_tb_end_text]

[if exp="f.ch2_watari_met === 1"]

[name_you]

[tb_start_text mode=1 ]
（この声は…）[p]
[_tb_end_text]

[endif]

[chara_show  name="ワタリ"  time="500"  wait="true"  storage="chara/6/watari-1.png"  width="593"  height="894"  left="333"  top="137"  reflect="false"  ]
[name_watari]

[tb_start_text mode=1 ]
あ、そこのお兄さん、こんにちは。[p]
聖書に興味をお持ちですか？それともすでにクリスチャンになっている方？[p]
[_tb_end_text]

[if exp="f.ch2_watari_met === 1"]

[name_you]

[tb_start_text mode=1 ]
ワタリ先生…でしたっけ？[p]
[_tb_end_text]

[name_watari]

[tb_start_text mode=1 ]
あ、前に少しだけお会いしましたよね？すみません、気が付かなくて。[p]
それと…今日はアオハルさんもいらっしゃるんですね。[p]
[_tb_end_text]

[else]

[name_you]

[tb_start_text mode=1 ]
はい、一応クリスチャンとして信仰を持っています。[p]
[_tb_end_text]

[name_watari]

[tb_start_text mode=1 ]
そうでしたか、私は[font color=#FFF100]＜ワタリ＞[resetfont]と申します。[r]未熟ながら、この街で伝道をずっとしています。[r]今後ともよろしくお願いいたしますね。[p]
それとそちらは…アオハルさんですね。今日はこちらのお友達の方とお散歩ですか？[p]
[_tb_end_text]

[endif]

[chara_move  name="ワタリ"  anim="false"  time="300"  effect="linear"  wait="true"  left="528"  top="136"  width="593"  height="894"  ]
[chara_show  name="アオハル"  time="1000"  wait="true"  storage="chara/14/aoharu-1.png"  width="605"  height="910"  left="170"  top="77"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
ワタリさん、こんにちは。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-3.png"  ]
[tb_start_text mode=1 ]
あの…この前はホントにすみませんでした。夜中だっていうのに電話かけちゃって…。[r]そっちも忙しいだろうに…ホントに迷惑ばっかりかけてしまって…[r]いっつも取り乱しちゃって…。[p]
[_tb_end_text]

[name_watari]

[tb_start_text mode=1 ]
いえいえ。お困りの際はいつでも連絡くださいね。[p]
最近はどうです？夜はちゃんと眠れていますか？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-1.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
そうですね…最近は１日で３時間半ぐらいは寝れているかな？[p]
[_tb_end_text]

[name_watari]

[tb_start_text mode=1 ]
そうですか、ちょっとずつ回復してますね。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
あ、そうだ！！ワタリ先生も何か飲みます？[r]すみません、僕たちばっかりコーヒー飲んじゃって…[p]
あそこの店で何か買ってきますよ？普通のコーヒーで良いですか？[p]
[_tb_end_text]

[name_watari]

[tb_start_text mode=1 ]
あ、いや、私は…[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
いいんですよ、ご馳走しますんで！！じゃあ買ってきますね！！[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[name_clear]

[tb_start_text mode=1 ]
アオハルさんは少し先のコーヒーショップまで走っていってしまった。[p]
[_tb_end_text]

[chara_move  name="ワタリ"  anim="false"  time="300"  effect="linear"  wait="true"  left="337"  top="119"  width="593"  height="894"  ]
[name_watari]

[tb_start_text mode=1 ]
はは、行っちゃいましたね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ワタリ先生はアオハルさんと交流があったのですか？[r]彼がさっき電話をしたとか言ってましたけど…[p]
[_tb_end_text]

[name_watari]

[tb_start_text mode=1 ]
交流というか、伝道の時に何度かお会いしている感じですね。[r]私の聖書の話を熱心に聞いてくださる人ですよ。[p]
まだ彼は教会とかには行ったことがないらしいですけどね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
なるほど、それでも通話とかはするんですね。[p]
[_tb_end_text]

[name_watari]

[tb_start_text mode=1 ]
私からはかけてないですけどね。[p]
２週間ぐらい前かな？夜の４時頃に彼から通話が来て。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
夜の４時か…牧師先生って大変ですね。[p]
[_tb_end_text]

[name_watari]

[tb_start_text mode=1 ]
そういう仕事ですからね。[p]
あなたも誰かをケアする時は、ああいう人の対応に追われないように[r]気をつけてくださいね。線引きはしっかりすることが大事です。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_watari]

[tb_start_text mode=1 ]
まぁ、彼は彼で大変そうですね。[p]
どうしても彼みたいな信仰をまだ持てない人、[r]つまり＜世の人＞ってのは平穏が無い生活から抜け出せないのですよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…だからあなたは伝道をしていると？[p]
[_tb_end_text]

[name_watari]

[tb_start_text mode=1 ]
それもありますね。[p]
それに、私はなるべく多くの人が救われてほしいと思ってます。[r]そして、その人が信仰者として自立してくれたらもっと良いですね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そこは同感ですね。[p]
[_tb_end_text]

[name_watari]

[tb_start_text mode=1 ]
とくに特定の教会にちゃんと所属できていない人は、[r]ずっと別の場所から別の場所へ移動し続けないと気が済まない。[p]
＜根を張る＞ってとても大事なことなんですよ。[p]
[_tb_end_text]

[chara_move  name="ワタリ"  anim="false"  time="300"  effect="linear"  wait="false"  left="536"  top="112"  width="593"  height="894"  ]
[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu-2.png"  width="612"  height="920"  left="146"  top="63"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
あ、すいません遅くなっちゃって！！砂糖とミルクはこの袋にあるんで。[r]それと、このワッフルなんですけどね…[p]
[_tb_end_text]

[name_watari]

[tb_start_text mode=1 ]
お菓子まであるなんて、色々と感謝です。[r]お出かけ、楽しんでくださいね。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ありがとうございます！！[p]
さ、行こうか？この先に海がよく見えるテラスがあるんだよ。[r]そこに行こうよ。[p]
[_tb_end_text]

[chara_hide  name="ワタリ"  time="500"  wait="true"  ]
[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[stopbgm  time="1200"  fadeout="true"  ]
[place_title text="海沿いのテラス"]

[place_bg storage="seaside-terrace_1.png"]

[playse  volume="65"  time="1000"  buf="0"  storage="wave.mp3"  fadein="true"  loop="true"  ]
[name_clear]

[tb_start_text mode=1 ]
あの散歩道を少し歩くとこの場所に到着した。綺麗なテラスのような場所だった。[r]日が傾き、海の向こうが金色に光っている。[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
俺たちは２人並んで、海に見とれていた。[p]
[_tb_end_text]

[chara_show  name="アオハル"  time="500"  wait="true"  storage="chara/14/aoharu-1.png"  width="604"  height="907"  left="332"  top="94"  reflect="false"  ]
[name_aoharu]

[tb_start_text mode=1 ]
良い景色だね。[p]
今日は久しぶりに楽しかったな。…ホントに楽しかったな。[p]
[_tb_end_text]

[eval exp="f.ch3_terrace_arcade_done = 0"]

[eval exp="f.ch3_terrace_watari_done = 0"]

[eval exp="f.ch3_terrace_chifuyu_done = 0"]

*Question

[name_you]

[tb_start_text mode=4 ]
（どんな話をしようか…）
[_tb_end_text]

[wait  time="1250"  ]
[if exp="f.ch3_terrace_arcade_done !== 1"]

[glink  color="black"  storage="chapter308.ks"  size="25"  text="商店街について"  target="*Arcade"  ]
[endif]

[if exp="f.ch3_terrace_watari_done !== 1"]

[glink  color="black"  storage="chapter308.ks"  size="25"  text="ワタリについて"  target="*Watari"  ]
[endif]

[if exp="f.ch3_terrace_chifuyu_done !== 1"]

[glink  color="black"  storage="chapter308.ks"  size="25"  text="チフユについて"  target="*Chifuyu"  ]
[endif]

[if exp="f.ch3_terrace_arcade_done === 1 && f.ch3_terrace_watari_done === 1 && f.ch3_terrace_chifuyu_done === 1"]

[glink  color="black"  storage="chapter308.ks"  size="25"  text="ROOTSでの投稿について"  target="*Roots"  ]
[endif]

[s  ]
*Arcade

[eval exp="f.ch3_terrace_arcade_done = 1"]

[name_you]

[tb_start_text mode=1 ]
どうして商店街でパフォーマンスをしていたんですか？[r]いつもあの場所でやっているとか？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
あそこは昔からのお気に入りの場所だったんだ。[r]今は廃れちゃったけど、子供の頃はよくあの商店街に行っていたんだ。[p]
あの奥の方に＜Figaro Theater（フィガロシアター）＞っていう劇場があってさ、[r]そこで色々と劇や映画を見るのが好きだったんだよね。[p]
小学校の時の社会科見学でも、あの劇場に行ったよ。[r]ステージだけじゃなくて裏方の照明器具や、音響室とかも入ることができてさ、[r]むっちゃ楽しかったな、あれは。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-1.png"  ]
[tb_start_text mode=1 ]
あの商店街にはさ、僕の思い出が詰まっているんだよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それでも、もっとたくさんの人に見てもらえることも悪くないのでは？[r]たとえば街の方だと人通りも多いし…[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-3.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
人が多いとさ…他のパフォーマーも多くなる。[p]
あそこでは僕は…ただの景色の一部になってしまう。そんな気がするんだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[jump  storage="chapter308.ks"  target="*Question"  ]
*Watari

[eval exp="f.ch3_terrace_watari_done = 1"]

[name_you]

[tb_start_text mode=1 ]
さっきの散歩道で会った人、ワタリ先生と知り合いだったんですか？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-1.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
ワタリさんね。何度かあの人が街頭で喋ってるのを聞いたことがあってさ。[r]向こうから話しかけてくれたんだ。それが最初だった。[r]その時、いっぱい喋ったよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
やっぱり聖書とか神様の話を？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
それもあったけど、それだけじゃない。人の生き方とかそんな話とかもしたかな。[r]あ、いや、それも聖書の話の１つかもね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ある意味そうかもですね。[p]
夜中に電話をかけたとか言ってましたね。何かトラブルとかが？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-3.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
あ、いや…なんていうか…不安になっただけだよ。[p]
それでさ…この人は牧師だから拒否しないだろうっていうよくない感情もあってさ。[r]あれはホントに良くなかった。きっと迷惑しただろうな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それが本当に辛い時だったなら、頼ってもいいのでは？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
人に頼りすぎもよくないけどね…もっと自分でどうにかしなきゃ。[p]
[_tb_end_text]

[jump  storage="chapter308.ks"  target="*Question"  ]
*Chifuyu

[eval exp="f.ch3_terrace_chifuyu_done = 1"]

[name_you]

[tb_start_text mode=1 ]
チフユさんとは知り合いだったんですか？ずっと交流があったとか？[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-1.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
たしかに知り合ってからけっこう長いかな？[r]商店街の年末のイベントかなにかで会って、話しかけたんだよね。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どうして話しかけたんですか？[p]
[_tb_end_text]

[heart_open_notice]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-3.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
あ、それはさ…綺麗な人だったから。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
なるほど。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
そしたらなんか、優しい人でさ。[r]なんかお店もやってるっていうから、行ってみたのが馴れ初めかな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それで今では常連になったと。[p]
[_tb_end_text]

[heart_open_notice]

[name_aoharu]

[tb_start_text mode=1 ]
アハハ、そういうことだね。良い人だよ、彼女はさ。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-1.png"  ]
[tb_start_text mode=1 ]
…ああいう人と結婚したいよね。陰で支えてくれるような人。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
彼女、思いやりのある人ですもんね。[p]
[_tb_end_text]

[heart_open_notice]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-2.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
そうなんだよ！！[p]
それでさ…この前だってさ、僕がお金なくてさ、その時にあの人がさ…[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
それから彼とチフユさんとの思い出話がしばらく続いた。[r]彼はとても楽しそうであった。[p]
[_tb_end_text]

[jump  storage="chapter308.ks"  target="*Question"  ]
*Roots

[name_you]

[tb_start_text mode=1 ]
[font color=#FFF100]＜Tri-Heads＞[resetfont]のＩＤ…アオハルさんのチャットを見たことがあります。[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-1.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="2000"  ]
[tb_show_message_window  ]
[chara_mod  name="アオハル"  time="200"  cross="true"  storage="chara/14/aoharu-5.png"  ]
[name_aoharu]

[tb_start_text mode=1 ]
アンタのＩＤ、[font color=#FFF100]＜Sabrina109＞[resetfont]もいたな。[p]
あの時はこちら側も驚いて、アンタをキックしてしまったようだな。[r]あのＩＤはこっち側にとって、大きな意味のあるものだったからさ。[r]悪く思わないでくれ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いつもあんな書き込みを？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
いや、あの時はかなり取り乱していたと記憶している。[p]
それに最近は…いや、いつもあんな感じだと思ってくれて相違ないかもな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
全部自分１人で書き込んでいるのですか？[r]まるで会話しているようなやり取りもあったような気が…[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
１人…まぁそうかもしれないが、一応違うことになっている。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
どういう意味？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
ある時から自分達が、[r]なんていうか複数人のように思える瞬間が出てきてしまったんだ。[r]最初はただの＜そういう認識＞だけだった。[p]
だが、やがてそれを切り替えられるようになって、今ではそれを使い分けるように…[p]
時々、あの書き込みの時のように自分が乱反射してしまうことはあるが、[r]それでも昔のように自殺衝動なんかは起きないようになってきた。[r]これは俺にとっての改善、適応、そして回復ってわけだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
強いストレスとかでそういう風になってしまう人がいると聞いたことがあります。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
俺も聞いたことがあるが、これがそういうのと同じなのかはわからない。[r]それに医師の診断を受けたこともないし、本質には俺も興味が無い。[r]今はちゃんと元気にやっている。それが全てだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="2000"  ]
[tb_show_message_window  ]
[tb_start_text mode=1 ]
それなら…どうしてSabrina109と会いたかったのですか？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
違っていたらごめんなさい。[r]でもあなたは、本当はまだ何かに苦しんでいるのでは？[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[tb_start_text mode=1 ]
俺は…元気でうまくやれていて…１人でも生きていける。[p]
独りじゃないし、孤独で苦しくても、心身が切り裂かれるような痛みにあっても、[p]
[_tb_end_text]

[chara_mod  name="アオハル"  time="1000"  cross="true"  storage="chara/14/aoharu-6.png"  ]
[tb_start_text mode=1 ]
助けを求めていても…自分が嫌いになっても…[p]
あれ…何て言おうとしたんだっけ？[p]
ちょっと待ってくれ。すぐに喋ることを決める。[p]
えっと…それから…いや待て、それだと…[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="2000"  ]
[tb_show_message_window  ]
[name_you]

[tb_start_text mode=1 ]
僕は今日、アオハルさんと過ごせて楽しかったです。[p]
[_tb_end_text]

[name_aoharu]

[tb_start_text mode=1 ]
…。[p]
君もすぐに僕のことを鬱陶しいと思うようになる。[p]
それに…それにさ…[p]
そんな優しい言葉を…次に会ったときに聞けないかもしれないじゃん？[r]それが怖いんだよ。[p]
[_tb_end_text]

[tb_start_text mode=1 ]
ごめん…今日はもう帰るよ。ありがとね、来てくれて。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あ！！アオハルさん待って、僕は…[p]
[_tb_end_text]

[chara_hide  name="アオハル"  time="500"  wait="true"  ]
[name_clear]

[tb_start_text mode=1 ]
こちらの言葉をも聞かず、アオハルさんは足早に去っていった。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[bg  time="3000"  method="crossfade"  storage="black-screen.png"  wait="true"  ]
[stopse  time="1000"  buf="0"  fadeout="true"  ]
[jump  storage="chapter309.ks"  target=""  ]

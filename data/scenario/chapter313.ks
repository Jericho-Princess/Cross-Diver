[_tb_system_call storage=system/_chapter313.ks]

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

[if exp="f.gameover_retry_id != 312"]

[eval exp="f.mental_warning_done = 0"]

[playse  volume="15"  time="1000"  buf="0"  storage="breathing.mp3"  loop="true"  fadein="true"  ]
[endif]

[eval exp="f.gameover_retry_id = 312"]

[eval exp="f.demon_face = 100"]

[place_title text="アオハルの心の世界/n３Ｆ　音響室"]

[place_bg storage="aoharu-theater_sound-1.png" dive_gauge="true"]

[name_clear]

[tb_start_text mode=1 ]
ここが音響室だ。[p]
そこは異様なオーラに満ちており、空間全体が人間を憎んでいるかのようであった。[p]
そして…[p]
[_tb_end_text]

[stopbgm  time="1000"  fadeout="true"  ]
[name_someone]

[tb_start_text mode=1 ]
お前は何だ？どうやって入ってきた？[p]
[_tb_end_text]

[playbgm  volume="70"  time="0"  loop="true"  storage="Writhe.mp3"  fadein="false"  ]
[tb_hide_message_window  ]
[chara_show  name="天を睨む悪霊"  time="4000"  wait="false"  storage="chara/16/Nazulva-normal.png"  width="584"  height="876"  left="348"  top="-86"  reflect="false"  ]
[wait  time="5000"  ]
[tb_show_message_window  ]
[name_clear]

[tb_start_text mode=1 ]
そこには巨大な[font color=#FFF100]＜女の顔＞[resetfont]があった。[r]形容し難い、おぞましい怪物がそこにいたのだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…っ！！[p]
お前が…放送アナウンスを流していたのか。[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
あの男め、鍵を開けたのか。[p]
すぐに立ち去れ。ここは貴様が来る場所ではない。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
お前こそ、この場所にふさわしい存在ではない。すぐに出ていけ。[r]さっきの気持ち悪いお前の＜お友達＞も、もう追い出してやったぞ？[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
あいつはどうでもいい。何も考えられないお前らと大差ない魂だ。[p]
そして、お前らも本当に哀れな奴らだ。[p]
この戦いの本当の意味を理解してはいないだろう。[r]そしてそのまま最後の日を迎えるのだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（悪霊との対話か。連戦になってしまい、残り時間もかなり少なくなってきた。）[p]
（こいつの計画も知っておきたいが、すぐに戦ってしまうのが得策か？）[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=4 ]
（話をするべきか？それとも戦うか？）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter313.ks"  size="25"  text="会話をする"  target="*Talk_a"  autopos="true"  ]
[glink  color="red"  storage="chapter313.ks"  size="25"  text="戦いを始める"  target="*Battle_start"  autopos="true"  ]
[s  ]
*Talk_a

[mental_damage value="2"]

[name_you]

[tb_start_text mode=1 ]
戦いの意味…？そもそもお前は何と戦っている？[r]お前はもともとアオハルさんとは関係ないだろう？[p]
[_tb_end_text]

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-raged.png"  ]
[name_nazulva]

[tb_start_text mode=1 ]
違う！！あの男が始めたことだ！！[r]奴がただ黙って過ごしていれば、私は何もしなかっただろうに。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
彼が何をした？[p]
[_tb_end_text]

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-normal.png"  ]
[name_nazulva]

[tb_start_text mode=1 ]
あの男め…無価値な[font color=#FFF100]＜救いの道＞[resetfont]を求めおったのだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
救いの道…？神様による解放のことか？[p]
[_tb_end_text]

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-raged.png"  ]
[name_nazulva]

[tb_start_text mode=1 ]
あれが解放だと！？ふざけるな！！[p]
あれは運命を自分で決めることを放棄させられる呪いだ！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
お前らにはそう見えているのか。[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
あの男は私たちのものだった！！貴様らはそれを奪おうとしたのだ！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あの人は、そもそも貴様の物ではないし、俺たちが奪ったわけでもない。[r]彼が決めたことだ。[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
彼が決めただと？いや、街のあの男がそそのかしたのだ！！[r]そしてお前らがこうして奪い取りに来た！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=4 ]
（街の男？誰のことだ？それよりも話を続けるべきか？それとも戦うか？）
[_tb_end_text]

[wait  time="1250"  ]
[glink  color="black"  storage="chapter313.ks"  size="25"  text="会話をする"  target="*Talk_b"  autopos="true"  ]
[glink  color="red"  storage="chapter313.ks"  size="25"  text="戦いを始める"  target="*Battle_start"  autopos="true"  ]
[s  ]
*Talk_b

[mental_damage value="3"]

[name_you]

[tb_start_text mode=1 ]
街の男とは誰のことだ。誰がアオハルさんをそそのかした？[p]
[_tb_end_text]

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-normal.png"  ]
[name_nazulva]

[tb_start_text mode=1 ]
哀れな魂、神の奴隷になりたがる無知な男だ。[p]
いつも街で[font color=#FFF100]＜福音のこと＞[resetfont]などと、馬鹿な話をしている男だ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（街で福音のことを…路傍伝道のことか？）[p]
（アオハルさんと会っていた伝道の人は…）[p]
（ワタリ先生の事か！？）[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
あの男には、しかるべき報いを与えてやる。苦痛を受けるべき存在なのだ。[p]
私だけなく他の者もそう思っているだろう。[r]すぐにでも奴の身と魂を引き裂いてやるべきだ！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
なるほど…だいたいわかった。お前はイエス・キリストが嫌いなだけなんだろう。[p]
[_tb_end_text]

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-raged.png"  ]
[name_nazulva]

[tb_start_text mode=1 ]
その名前を出すな！！お前もアイツの奴隷だ！！[p]
お前にも報いを与えてやらねばいけないな。[p]
[_tb_end_text]

*Battle_start

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-normal.png"  ]
[name_nazulva]

[tb_start_text mode=1 ]
自身の選択が何をもたらすか、それを身をもって知るがいい。[p]
[_tb_end_text]

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-raged.png"  ]
[tb_start_text mode=1 ]
報いを与えるのはこの[font color=#FFF100]＜ナズルヴァ＞[resetfont]だ。[r]天を睨む者の名は、ナズルヴァだ！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そうか。ナズルヴァよ、お前とは分かり合えそうにないな。[p]
始めようか？俺も機嫌が悪くなってきたところだ。[p]
[_tb_end_text]

[stopbgm  time="1000"  ]
[playbgm  volume="65"  time="0"  loop="true"  storage="Dangerous-scene.mp3"  fadein="true"  ]
[mental_damage value="3"]

[wait  time="1000"  ]
*logos1

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-normal.png"  ]
[set_bad_choice_color]

[name_nazulva]

[tb_start_text mode=4 ]
そもそも神が愛するのは信仰のある者だ。あの男には信仰など無い。
[_tb_end_text]

[wait  time="4000"  ]
[logos_timer_start storage="chapter313.ks" target="*logos1_timeout" duration="30000"]

[glink  color="black"  storage="chapter313.ks"  size="25"  text="信じきれなくても、神に助けを求められる。"  target="*logos1_a"  autopos="true"  ]
[if exp="tf.bad_choice_color == 'blue'"]

[glink  color="blue"  storage="chapter313.ks"  size="25"  text="アオハルさんは良い人だ。神に愛される資格はある。"  target="*logos1_b"  autopos="true"  ]
[else]

[glink  color="black"  storage="chapter313.ks"  size="25"  text="アオハルさんは良い人だ。神に愛される資格はある。"  target="*logos1_b"  autopos="true"  ]
[endif]

[glink  color="black"  storage="chapter313.ks"  size="25"  text="自分達が罪人の時にキリストが死んで愛を示した。"  target="*logos1_c"  autopos="true"  ]
[s  ]
*logos1_timeout

[logos_timer_stop]

[cm  ]
[mental_damage value="8"]

[name_system]

[tb_start_text mode=1 ]
あなたは恐れに飲まれてしまった。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos2"  ]
*logos1_a

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
完全に信じきることができなくても、神に助けは求めることはできる。[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
いつ、あの男は神に助けを求めた？お前はそれを聞いたのか？[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos2"  ]
*logos1_b

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
あの人は誰かのために命を燃やせる人だ。それだけでも神に愛される理由はある。[p]
[_tb_end_text]

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-raged.png"  ]
[name_nazulva]

[tb_start_text mode=1 ]
アイツが誰かを見捨てた日はどうなる！？[r]お前はあの男が常に善人であったと言い切れるか！？[r]くだらない戯言だ！！お前も嘘つきなのだ！！[p]
[_tb_end_text]

[mental_damage value="9"]

[jump  storage="chapter313.ks"  target="*logos2"  ]
*logos1_c

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
私たちがまだ罪人であった時、キリストが私達の為に死んでくださったことにより、[r]神は私たちに対するご自身の愛を明らかにしておられます。[r]新約聖書 ローマ人への手紙 ５：８ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-raged.png"  ]
[tb_eval  exp="f.demon_face-=30"  name="demon_face"  cmd="-="  op="t"  val="30"  val_2="undefined"  ]
[name_nazulva]

[tb_start_text mode=1 ]
それは無駄な死だ！！不死なる神が死んでみせたことに意味など無い！！[r]くだらないパフォーマンスにすぎないのだ！！[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が大きく弱まった。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos2"  ]
*logos2

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-normal.png"  ]
[mental_damage value="3"]

[set_bad_choice_color]

[name_nazulva]

[tb_start_text mode=4 ]
あの街に人間は腐るほど住んでいる。神は信仰の無い人間を忘れているのだ。
[_tb_end_text]

[wait  time="4000"  ]
[logos_timer_start storage="chapter313.ks" target="*logos2_timeout" duration="30000"]

[if exp="tf.bad_choice_color == 'blue'"]

[glink  color="blue"  storage="chapter313.ks"  size="25"  text="彼のショーは人の記憶として残り続ける。"  target="*logos2_a"  autopos="true"  ]
[else]

[glink  color="black"  storage="chapter313.ks"  size="25"  text="彼のショーは人の記憶として残り続ける。"  target="*logos2_a"  autopos="true"  ]
[endif]

[glink  color="black"  storage="chapter313.ks"  size="25"  text="彼にも信仰が芽生え始めている。"  target="*logos2_b"  autopos="true"  ]
[glink  color="black"  storage="chapter313.ks"  size="25"  text="人は忘れても、神は忘れない。"  target="*logos2_c"  autopos="true"  ]
[s  ]
*logos2_timeout

[logos_timer_stop]

[cm  ]
[mental_damage value="7"]

[name_system]

[tb_start_text mode=1 ]
あなたは恐れに飲まれてしまった。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos3"  ]
*logos2_a

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
あの人のショーを見て、今でも覚えている人はいる。俺は彼を決して忘れたりしない。[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
契約無き記憶なぞ、すぐに塵と化すものだ。[p]
[_tb_end_text]

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-raged.png"  ]
[tb_start_text mode=1 ]
貴様と同じく、全てが忘却の海に沈むのだ！！[p]
[_tb_end_text]

[mental_damage value="9"]

[jump  storage="chapter313.ks"  target="*logos3"  ]
*logos2_b

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
あの人にも信仰が芽生え始めている。癒しを求め始めたのはそのためだ。[p]
これは神を求めさせるためであって、もし探り求めることでもあるなら、[r]神を見いだすこともあるのです。[r]確かに神は、私たち一人一人から遠く離れてはおられません。[r]新約聖書 使徒の働き １７：:２７ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[tb_eval  exp="f.demon_face-=15"  name="demon_face"  cmd="-="  op="t"  val="15"  val_2="undefined"  ]
[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[name_nazulva]

[tb_start_text mode=1 ]
奴が探し求めている物は＜その場しのぎ＞だ！！神ではない！！[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が少し弱まった。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos3"  ]
*logos2_c

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
女が自分の乳飲み子を忘れようか。自分の胎の子をあわれまないだろうか。[r]たとい、女たちが忘れても、このわたしはあなたを忘れない。[r]旧約聖書 イザヤ書 ４９：１５ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-raged.png"  ]
[tb_eval  exp="f.demon_face-=30"  name="demon_face"  cmd="-="  op="t"  val="30"  val_2="undefined"  ]
[name_nazulva]

[tb_start_text mode=1 ]
嘘だ！！神が哀れな不平不満をあしらっただけだ！！[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が大きく弱まった。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos3"  ]
*logos3

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-normal.png"  ]
[mental_damage value="2"]

[set_bad_choice_color]

[name_nazulva]

[tb_start_text mode=4 ]
外の世界でのあの男は偽物だった。神が愛したのはあの偽物の方だったのだ。
[_tb_end_text]

[wait  time="4000"  ]
[logos_timer_start storage="chapter313.ks" target="*logos3_timeout" duration="30000"]

[glink  color="black"  storage="chapter313.ks"  size="25"  text="神は、外から見える姿だけで人を判断しない。"  target="*logos3_a"  autopos="true"  ]
[if exp="tf.bad_choice_color == 'blue'"]

[glink  color="blue"  storage="chapter313.ks"  size="25"  text="偽物ではなく、あれが本来の彼だ。"  target="*logos3_b"  autopos="true"  ]
[else]

[glink  color="black"  storage="chapter313.ks"  size="25"  text="偽物ではなく、あれが本来の彼だ。"  target="*logos3_b"  autopos="true"  ]
[endif]

[glink  color="black"  storage="chapter313.ks"  size="25"  text="弱い時にこそ、神の力は働く。"  target="*logos3_c"  autopos="true"  ]
[s  ]
*logos3_timeout

[logos_timer_stop]

[cm  ]
[mental_damage value="8"]

[name_system]

[tb_start_text mode=1 ]
あなたは恐れに飲まれてしまった。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos4"  ]
*logos3_a

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
人はうわべを見るが、主は心を見る。[r]旧約聖書  サムエル記上 １６：７ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-raged.png"  ]
[tb_eval  exp="f.demon_face-=20"  name="demon_face"  cmd="-="  op="t"  val="20"  val_2="undefined"  ]
[name_nazulva]

[tb_start_text mode=1 ]
ならばあの醜い姿を神に見せてみろ！！きっと報いを与えるだろう！！[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が大きく弱まった。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos4"  ]
*logos3_b

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
あれは偽物ではない。あの人は変わったんだ。神様ももっと愛するようになる！！[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
そうだな。そして神は元の醜い姿をより強く憎悪することだろうな。[r]そして時が過ぎれば、また新しい姿を憎悪するだろう。[p]
[_tb_end_text]

[mental_damage value="7"]

[jump  storage="chapter313.ks"  target="*logos4"  ]
*logos3_c

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
キリストの力は弱さのうちに現れる。[r]新約聖書 コリント人への第二の手紙 １２：９ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[tb_eval  exp="f.demon_face-=15"  name="demon_face"  cmd="-="  op="t"  val="15"  val_2="undefined"  ]
[name_nazulva]

[tb_start_text mode=1 ]
だが、あの男は自分の弱さを捨てた。それは奴が神の力を拒んだということだ。[r]それは背信的な行為に他ならないのだ。[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が少し弱まった。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos4"  ]
*logos4

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-normal.png"  ]
[mental_damage value="2"]

[set_bad_choice_color]

[name_nazulva]

[tb_start_text mode=4 ]
貴様も鏡を覗いてみろ。その姿は神からは程遠い存在だとわかるはずだ。
[_tb_end_text]

[wait  time="4000"  ]
[logos_timer_start storage="chapter313.ks" target="*logos4_timeout" duration="30000"]

[if exp="tf.bad_choice_color == 'blue'"]

[glink  color="blue"  storage="chapter313.ks"  size="25"  text="自分自身は見てはいけない。見るのは神だけだ。"  target="*logos4_a"  autopos="true"  ]
[else]

[glink  color="black"  storage="chapter313.ks"  size="25"  text="自分自身を見てはいけない。見るのは神だけだ。"  target="*logos4_a"  autopos="true"  ]
[endif]

[glink  color="black"  storage="chapter313.ks"  size="25"  text="程遠いからこそ、神のすごさが理解できる。"  target="*logos4_b"  autopos="true"  ]
[glink  color="black"  storage="chapter313.ks"  size="25"  text="いかなる物も自分を神の愛から引き離せない。"  target="*logos4_c"  autopos="true"  ]
[s  ]
*logos4_timeout

[logos_timer_stop]

[cm  ]
[mental_damage value="10"]

[name_system]

[tb_start_text mode=1 ]
あなたは恐れに飲まれてしまった。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos5"  ]
*logos4_a

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
自分自身のことを見てはいけない。人は神だけを見るべきだ。[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
あぁ、そうだ！！あの男は自分を見つめることを放棄したのだ！！[r]そして、神にはその視線すら向けていない！！[p]
お前の言う通り、あの男は神を否認する忌々しき人間なのだ！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いや、違う…彼はまだ何を見るべきか知らないだけだ。[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
そうだ！！何も知らない、無知で滅びに向かうべき存在なのだ！！[p]
やはりそうだ！！お前はあの男を拒否し、否定するために来訪したのだ！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
違う…俺は…俺は…[p]
[_tb_end_text]

[mental_damage value="50"]

[jump  storage="chapter313.ks"  target="*logos5"  ]
*logos4_b

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
自分と程遠い存在だからこそ、神のすごさが理解できる。主のすごさがわかる。[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
そして知ることだろう、自身の醜い本質をな。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos5"  ]
*logos4_c

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
力ある者も、 高さも、深さも、そのほかのどんな被造物も、[r]私たちの主キリスト・イエスにある神の愛から、[r]私たちを引き離すことはできません。[r]新約聖書 ローマの信徒への手紙 ８：３８～３９ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[tb_eval  exp="f.demon_face-=20"  name="demon_face"  cmd="-="  op="t"  val="20"  val_2="undefined"  ]
[name_nazulva]

[tb_start_text mode=1 ]
無駄なことだ！！ならば私は人間自体を打ち砕くまでだ！！[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が大きく弱まった。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos5"  ]
*logos5

[mental_damage value="3"]

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-raged.png"  ]
[set_bad_choice_color]

[name_nazulva]

[tb_start_text mode=4 ]
あの男は神から与えられた弱さを憎んだ。そして神はその＜背信者＞を滅ぼすのだ！！
[_tb_end_text]

[wait  time="4000"  ]
[logos_timer_start storage="chapter313.ks" target="*logos5_timeout" duration="30000"]

[glink  color="black"  storage="chapter313.ks"  size="25"  text="彼は弱さを憎んだわけじゃない。"  target="*logos5_a"  autopos="true"  ]
[glink  color="black"  storage="chapter313.ks"  size="25"  text="イエス様が来たのは、世を救うためだ。"  target="*logos5_b"  autopos="true"  ]
[if exp="tf.bad_choice_color == 'blue'"]

[glink  color="blue"  storage="chapter313.ks"  size="25"  text="彼も神を知れば正しい人間になれる。"  target="*logos5_c"  autopos="true"  ]
[else]

[glink  color="black"  storage="chapter313.ks"  size="25"  text="彼も神を知れば正しい人間になれる。"  target="*logos5_c"  autopos="true"  ]
[endif]

[s  ]
*logos5_timeout

[logos_timer_stop]

[cm  ]
[mental_damage value="25"]

[name_system]

[tb_start_text mode=1 ]
あなたは恐れに飲まれてしまった。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos_result"  ]
*logos5_a

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
彼は弱さを憎んだわけじゃない。本当の自分を探しているだけだ！！[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
ならばすぐに知ることだろう！！あの寝たきりの姿をもう一度見つけ出すのだ！！[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos_result"  ]
*logos5_b

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
神が御子を世に遣わしたのは、世を裁くためではなく、[r]御子によって世が救われるためである。[r]新約聖書 ヨハネによる福音書 ３：１７ にそう書いてある。[p]
イエスキリストの御名により命じる。出ていけ！！[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[tb_eval  exp="f.demon_face-=50"  name="demon_face"  cmd="-="  op="t"  val="50"  val_2="undefined"  ]
[name_nazulva]

[tb_start_text mode=1 ]
ふざけるな！！滅びだ！！神は貴様らを滅ぼす＜災い＞そのものだ！！[p]
[_tb_end_text]

[name_system]

[tb_start_text mode=1 ]
悪霊の力が大きく弱まった。[p]
[_tb_end_text]

[jump  storage="chapter313.ks"  target="*logos_result"  ]
*logos5_c

[logos_timer_stop]

[name_you]

[tb_start_text mode=1 ]
彼も神を知れば正しい人間になれる。俺は彼と神様を信じている！！[p]
[_tb_end_text]

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-normal.png"  ]
[name_nazulva]

[tb_start_text mode=1 ]
あれだけ福音を聞いたが、あの男は無視をした。正しい人間になれなかったのだ。[r]奴の手元にはチャンスは無かったのだ。[p]
[_tb_end_text]

[mental_damage value="5"]

[jump  storage="chapter313.ks"  target="*logos_result"  ]
*logos_result

[if exp="f.demon_face <= 0"]

[jump  storage="chapter313.ks"  target="*logos_win"  ]
[endif]

*logos_lose

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-raged.png"  ]
[name_nazulva]

[tb_start_text mode=1 ]
哀れな神の奴隷よ、やはり私の方が正しかったのだ！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
違う！！まだ勝負は終わっていない！！[p]
[_tb_end_text]

[chara_mod  name="天を睨む悪霊"  time="200"  cross="true"  storage="chara/16/Nazulva-normal.png"  ]
[name_nazulva]

[tb_start_text mode=1 ]
あぁ、そうだな。[p]
ならば…今度はコイツと殺し合ってもらおうか。[p]
[_tb_end_text]

[hide_dive_gauge]

[chara_hide  name="天を睨む悪霊"  time="500"  wait="true"  ]
[chara_show  name="天を睨む悪霊"  time="1000"  wait="true"  storage="chara/16/Nazulva-mirror.png"  width="425"  height="641"  left="436"  top="12"  reflect="false"  ]
[name_clear]

[tb_start_text mode=1 ]
巨大な鏡の生き物が目の前に現れた。[p]
そこには自分が映っており、そしてそれは醜く溶け始めたのだ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
違う…俺はそんなに醜くない…やめろ…[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
そうか？これは醜いのか？[p]
それならこうしてやるべきだな。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
やめろ…やめてくれ…[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
さぁ、報いを受けろ！！[p]
[_tb_end_text]

[stopse  time="1000"  buf="0"  ]
[chara_hide  name="天を睨む悪霊"  time="0"  wait="false"  pos_mode="true"  ]
[tb_hide_message_window  ]
[stopbgm  time="0"  ]
[playse  volume="100"  time="0"  buf="4"  storage="broken-mirror.mp3"  ]
[bg  time="100"  method="vanishIn"  storage="aoharu-theater_sound-2.png"  cross="true"  ]
[wait  time="3000"  ]
[bg  time="5000"  method="crossfade"  storage="black-screen.png"  ]
[tb_show_message_window  ]
[name_clear]

[tb_start_text mode=1 ]
目の前が真っ暗になった。[p]
それから自分は何も感じられなくなってしまった。[p]
自分はバラバラにちぎれてしまったのだ。もう動くことは無いのだろう。[p]
[_tb_end_text]

[eval exp="f.mental = 0"]

[jump  storage="gameover.ks"  target="*gameover_start"  ]
*logos_win

[name_you]

[tb_start_text mode=1 ]
哀れなのはお前の方だったな。やはりお前は最初からすでに負けていたのだ！！[p]
[_tb_end_text]

[name_nazulva]

[tb_start_text mode=1 ]
ふざけるな！！お前も、そしてあの男も神に洗脳されているだけだ！！[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
いや、自分で選んだことだ。選択したから、この場所にいる。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
お前との話はもう終わりだ！！[p]
イエスの御名によって命じる。ここから立ち去れ！！[p]
[_tb_end_text]

[stopbgm  time="1000"  fadeout="false"  ]
[playse  volume="100"  time="1000"  buf="3"  storage="thunder-magic.mp3"  ]
[chara_mod  name="天を睨む悪霊"  time="1000"  cross="true"  storage="chara/16/Nazulva-defeated.png"  ]
[name_nazulva]

[tb_start_text mode=1 ]
あ…[p]
何故だ…何故…私から奪って…[p]
[_tb_end_text]

[chara_hide  name="天を睨む悪霊"  time="5000"  wait="false"  ]
[wait  time="1000"  ]
[name_clear]

[tb_start_text mode=1 ]
悪霊は塵になって消えていく。[p]
[_tb_end_text]

[playse  volume="100"  time="1000"  buf="1"  storage="iron-door-open.mp3"  ]
[playse  volume="100"  time="500"  buf="3"  storage="wind-blowing.mp3"  fadein="true"  loop="true"  ]
[tb_start_text mode=1 ]
扉が開き、部屋に風が吹いた。[p]
[_tb_end_text]

[bg  time="5000"  method="crossfade"  storage="aoharu-theater_sound-3.png"  ]
[tb_start_text mode=1 ]
そして風は、その塵をどこかに連れて行った。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（ダメだ…限界が近い。）[p]
（アオハルさんに…楽屋…急がないと…）[p]
[_tb_end_text]

[name_clear]

[tb_hide_message_window  ]
[stopse  time="1000"  buf="3"  fadeout="true"  ]
[jump  storage="chapter314.ks"  target=""  ]

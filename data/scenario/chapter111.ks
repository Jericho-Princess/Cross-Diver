[_tb_system_call storage=system/_chapter111.ks]

[call  storage="system/_chapter_init.ks"  target=""  ]
[place_title text="＜祈りの丘＞公園"]

[playbgm  volume="45"  time="2000"  loop="true"  storage="Sound-of-Doom.mp3"  fadein="true"  ]
[place_bg storage="prayers-park.png"]

[chara_show  name="コタニ"  time="1000"  wait="true"  storage="chara/3/kotani-5.png"  width="609"  height="916"  left="135"  top="63"  reflect="false"  ]
[name_kotani]

[tb_start_text mode=1 ]
あぁ、主よ、彼の働きを守ってください。[r]彼女の心を守ってください。[p]
あぁ、主よ、あなたはなんと力があり、[r]それから、それから…[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（…ん？）[p]
（今、何時だ…？）[p]
（それよりダイブはどうなった？うまくいったか？）[p]


[_tb_end_text]

[chara_mod  name="コタニ"  time="200"  cross="true"  storage="chara/3/kotani-4.png"  ]
[name_kotani]

[tb_start_text mode=1 ]
あっ！？[p]
主よ！！ありがとうございます！！[p]
帰ってきた！！どうだった！？[r]何か視えた！？悪い奴とかいた！？[r]やっつけた！？勝ったんでしょ！？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そんな大声じゃなくても聞こえる。[p]
多分うまくいった…。[r]それでリナちゃんは？[p]
[_tb_end_text]

[chara_mod  name="コタニ"  time="200"  cross="true"  storage="chara/3/kotani-3.png"  ]
[name_kotani]

[tb_start_text mode=1 ]
僕が祈ってたら、リナちゃんがなんか、[r]もごもご言いながらぐったりしちゃってさ。[p]
霊的な戦いをしてるんだろうって、すぐわかったからさ、[r]それでずっとここで祈っててさ、そしたら、[p]
[_tb_end_text]

[chara_mod  name="コタニ"  time="200"  cross="true"  storage="chara/3/kotani-6.png"  ]
[tb_start_text mode=1 ]
あ、ちょっと待って！？あっ、リナちゃん起きた！？[r]大丈夫！？生きてる！？[r]何見たの！？教えてよ！？神様見た！？[p]
[_tb_end_text]

[chara_show  name="リナ"  time="1000"  wait="true"  storage="chara/4/rina-8.png"  width="473"  height="713"  left="609"  top="154"  reflect="false"  ]
[name_rina]

[tb_start_text mode=1 ]
あれ…私…なんか…夢を…。[p]
変な映像が頭の中に浮かんでて…そこに私が…あれ…？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…とにかく無事で良かった。[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
本当に心配しちゃってさ…死んじゃったらどうしよ！？って思ってさ、[r]救急車でもないでしょ、これ！？[p]
まぁ帰ってくるって信じてたから、アレなんだけどね。[p]

[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
（こいつ、人の苦労も知らないで…。）[p]

[_tb_end_text]

[chara_mod  name="コタニ"  time="200"  cross="true"  storage="chara/3/kotani-5.png"  ]
[name_kotani]

[tb_start_text mode=1 ]
いやぁ、うまくいったみたいで良かった良かった。[r]それじゃあ、ちょっと祈ってもいい？[p]
あぁ、神様感謝します、やっぱり貴方は真実の神であり、私たちに命を…[p]
[_tb_end_text]

[name_rina]

[tb_start_text mode=1 ]
…ねぇ、コタニさんって、なんであんな元気なの？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
俺にもわからん…。[p]

[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
それからコタニの20分の祈りの後、俺達は解散することにした。[r]それは日付も変わってしまうような時刻だった。[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
僕はもう少し、ここで祈ってから帰るよ。[r]好きなんだよね、ここで祈るの。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
わかった、俺はショッピングモールにまだ車を停めてある。[r]それでリナちゃんを家の近くまで送っていくよ。[p]
[_tb_end_text]

[chara_mod  name="コタニ"  time="200"  cross="true"  storage="chara/3/kotani-3.png"  ]
[name_kotani]

[tb_start_text mode=1 ]
オッケー。じゃあ、また連絡するね。[r]そっちから連絡しても良いよ？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ははっ、そうだな。じゃあ、また連絡する。[p]
またな。[p]
[_tb_end_text]

[chara_hide  name="コタニ"  time="1000"  wait="false"  pos_mode="false"  ]
[stopbgm  time="1000"  fadeout="true"  ]
[chara_hide  name="リナ"  time="1000"  wait="true"  pos_mode="false"  ]
[playse  volume="45"  time="2000"  buf="0"  storage="street-traffic.mp3"  loop="true"  fadein="true"  ]
[place_title text="帰路"]

[playbgm  volume="80"  time="500"  loop="true"  storage="morning-due.mp3"  fadein="true"  ]
[place_bg storage="way-back1.png"]

[name_rina]

[tb_start_text mode=1 ]
あのさ、よくわかんないんだけど…[p]
[r]ずっと私のことを呼んでくれてた？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
ん？どうして？[p]
[_tb_end_text]

[name_rina]

[tb_start_text mode=1 ]
ううん…なんでもない…。[p]
…あの魚、アモちゃんが、死んじゃった時のことなんだけどさ、[r]私が小学校から帰ってきたらもう死んじゃっててさ、[p]
すごく悲しくなって、夜まで泣いててさ、[r]仕事から帰ってきたお母さんに泣きついたんだ。[p]
そしたらさ、お母さんにただの魚でしょ？だって言われちゃってさ、[r]それがすごくショックだったんだよね。[r]あ、私の気持ち、わかってくれないんだって。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…人間って、そういうものだ。[p]
悪気がなくても、誰かの大事なものを軽く扱ってしまうことがある。[p]
俺も、そういう無理解が嫌いだ。[p]
[_tb_end_text]

[name_rina]

[tb_start_text mode=1 ]
そうかもね…。[p]
それでね、その後のこと、死んじゃった後のこと、やっと思い出せたの。[p]
なんで忘れちゃってたんだろうって、今でもわからないんだけどね。[p]
私、家の裏に物置があってね、その横にアモちゃんを埋めてあげたの。[r]バイバイ、今までありがとね。って言ってさ。[p]
私、ちゃんと ＜お別れ＞ をしてた。[p]
それなのに、私はアモちゃんを呼び続けちゃってさ…。[r]だから、色々おかしくなっちゃったんだと思うの。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=4 ]
（失った悲しみか…。）
[_tb_end_text]

[wait  time="1500"  ]
[glink  color="black"  storage="chapter111.ks"  size="25"  text="アモちゃんは幸せだったよ"  autopos="true"  target="*A"  ]
[glink  color="black"  storage="chapter111.ks"  size="25"  text="神様は全部知ってたよ"  autopos="true"  target="*B"  ]
[s  ]
*A

[name_you]

[tb_start_text mode=1 ]
アモちゃんは幸せだったと思うよ。[p]
[_tb_end_text]

[tb_eval  exp="f.empathy+=6"  name="empathy"  cmd="+="  op="t"  val="6"  val_2="undefined"  ]
[name_rina]

[tb_start_text mode=1 ]
…。[p]
…そうね、私もそうだと嬉しいかな。[p]
[_tb_end_text]

[jump  storage="chapter111.ks"  target="*common"  ]
*B

[name_you]

[tb_start_text mode=1 ]
神様は全部知ってたよ。[p]
死んじゃって悲しんだこと、泣いたこと。[r]お母さんにわかってもらえなくて寂しかったこと。[p]
その後も、辛かったこと…。[p]
[_tb_end_text]

[tb_eval  exp="f.faith+=4"  name="faith"  cmd="+="  op="t"  val="4"  val_2="undefined"  ]
[name_rina]

[tb_start_text mode=1 ]
神様…？[r]あなたもコタニさんみたいね。[p]
そういえば、公園で見た夢？の中でね、なんか光る暖かい人に会ったような気がする。[p]
私、あの人を知ってるような気がしてさ。[r]あの人、私のこと知ってると思う？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
あぁ、きっと知っているよ。[r]全部、見てくれてたと思うよ。[p]
[_tb_end_text]

[name_rina]

[tb_start_text mode=1 ]
そっか…神様か…。[p]
[_tb_end_text]

[jump  storage="chapter111.ks"  target="*common"  ]
*common

[name_rina]

[tb_start_text mode=1 ]
…。[p]
…ねぇ、私、これからどうしたらいいと思う？[p]
だって結局、何も変わってないじゃん？[r]お母さんだって、みんなだって、急に分かり合えるようになるわけじゃない。[p]
…。[p]
私ね…やっぱり…。[p]
[_tb_end_text]

[wait  time="1500"  ]
[name_rina]

[tb_start_text mode=1 ]
まだ…人が嫌いかも…。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[wait  time="1500"  ]
[tb_start_text mode=1 ]
…俺も。[p]
[_tb_end_text]

[name_rina]

[tb_start_text mode=1 ]
…？[p]
[_tb_end_text]

[wait  time="1000"  ]
[name_you]

[tb_start_text mode=1 ]
俺も人が嫌いだよ…。[p]
[_tb_end_text]

[name_rina]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
…。[p]
[_tb_end_text]

[name_rina]

[tb_start_text mode=1 ]
ふぅーん…。[p]
[_tb_end_text]

[wait  time="3000"  ]
[bg  time="500"  method="crossfade"  storage="way-back2.png"  ]
[tb_start_text mode=1 ]
…ありがと。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[wait  time="3000"  ]
[name_clear]

[chara_hide_all  time="500"  ]
[skipstop]

[autostop]

[bg  storage="chapter-title.png"  time="1250"  method="crossfade"  wait="true"  ]
[layopt layer="0" page="fore" visible="true"]

[ptext layer="0" page="fore" name="chapter_title_number" x="0" y="218" width="1280px" align="center" size="60" face="'Times New Roman',serif" color="0xffffff" text="Chapter 1" time="1050"]

[ptext layer="0" page="fore" name="chapter_title_name" x="0" y="320" width="1280px" align="center" size="110" face="Georgia,'Times New Roman',serif" color="0xffffff" text="Calling Me" time="1400"]

[ptext layer="0" page="fore" name="chapter_title_end" x="0" y="485" width="1280px" align="center" size="60" face="'Times New Roman',serif" color="0xffffff" text="END" time="1400"]

[l  ]
[free layer="0" page="fore" name="chapter_title_number" time="1500" wait="false"]

[free layer="0" page="fore" name="chapter_title_name" time="1500" wait="false"]

[free layer="0" page="fore" name="chapter_title_end" time="1500" wait="false"]

[bg  storage="black-screen.png"  time="1500"  method="crossfade"  wait="true"  ]
*ask_continue

[glink  color="black"  storage="chapter111.ks"  size="30"  text="Chapter&nbsp;２&nbsp;に進む"  x="475"  y="250"  width=""  height=""  _clickable_img=""  target="*Go_Chapter2"  autopos="false"  ]
[glink  color="black"  storage="chapter111.ks"  size="30"  text="タイトル　に戻る"  x="475"  y="450"  width=""  height=""  _clickable_img=""  target="*Go_Title"  autopos="false"  ]
[s  ]
*Go_Chapter2

[playse  volume="100"  time="1000"  buf="0"  storage="button-confirm.mp3"  ]
[stopbgm  time="1000"  fadeout="true"  ]
[jump  storage="chapter201.ks"  target=""  ]
*Go_Title

[playse  volume="100"  time="1000"  buf="0"  storage="button-confirm.mp3"  ]
[tb_show_message_window  ]
[name_clear]

[tb_start_text mode=1 ]
タイトルに戻ると、セーブされていない進行度はリセットされます。[p]
[_tb_end_text]

[tb_start_text mode=4 ]
タイトルに戻りますか？
[_tb_end_text]

[wait  time="1000"  ]
[glink  color="black"  storage="chapter111.ks"  size="30"  target="*go_title-cancel"  text="やっぱり戻らない"  autopos="true"  ]
[glink  color="black"  storage="chapter111.ks"  size="30"  target="*go_title-yes"  text="タイトルに戻る"  autopos="true"  x="100"  y="100"  width=""  height=""  _clickable_img=""  ]
[s  ]
*go_title-cancel

[playse  volume="100"  time="1000"  buf="0"  storage="button-confirm.mp3"  ]
[jump  storage="chapter111.ks"  target="*ask_continue"  ]
*go_title-yes

[playse  volume="100"  time="1000"  buf="0"  storage="button-confirm.mp3"  ]
[stopbgm  time="1000"  fadeout="true"  ]
[jump  storage="title_screen.ks"  target="*start"  ]

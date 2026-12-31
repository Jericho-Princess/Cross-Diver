[_tb_system_call storage=system/_chapter104.ks]

[call  storage="system/_chapter_init.ks"  target=""  ]
[place_title text="２０５号室"]

[place_bg storage="room205.png"]

[name_clear]

[tb_start_text mode=1 ]
コタニがマンションの一室に案内してくれた。[r]部屋は205号室。角部屋のようだ。[p]
部屋に入ると家具はベッドと机ぐらいしかない。[r]まるでビジネスホテルのようだ。[p]
[_tb_end_text]

[chara_show  name="コタニ"  time="1000"  wait="true"  storage="chara/3/kotani-2.png"  width="675"  height="1014"  left="338"  top="39"  reflect="false"  ]
[name_kotani]

[tb_start_text mode=1 ]
自由に使ってくださいね。[r]今日はもう遅いんで、ゆっくり休んでください。[p]
また明日のお昼に僕もまた来ますし、何かあったら連絡してくださいよ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
連絡か…悪いけど、俺は自分の端末を持ってないんだ。[r]前に所属していた場所では、あまり端末は持たない方が良いと言われて…[p]
それが習慣になって、今でも持ってないんだ。必要性は感じているが…[p]

[_tb_end_text]

[chara_mod  name="コタニ"  time="200"  cross="true"  storage="chara/3/kotani-4.png"  ]
[name_kotani]

[tb_start_text mode=1 ]
えっ、マジすか！？[p]
…ってことは、やっぱりこれを持つのが決まってたワケかも？[p]
[_tb_end_text]

[chara_mod  name="コタニ"  time="200"  cross="true"  storage="chara/3/kotani-2.png"  ]
[tb_start_text mode=1 ]
…ってことは、やっぱりこれを持つのが決まってたワケかもね？[p]
[_tb_end_text]

[tb_image_show  time="0"  storage="default/item-frame.png"  width="424"  height="424"  x="818"  y="60"  _clickable_img=""  name="img_15"  ]
[tb_image_show  time="1000"  storage="default/phone1.png"  width="212"  height="375"  name="img_16"  x="923"  y="91"  _clickable_img=""  ]
[name_clear]

[tb_start_text mode=1 ]
彼は１つの端末を手渡してくれた。[r]使用感のある、少し古めの端末だった。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
これは…誰の物だ？俺が使っていいのか？[p]
[_tb_end_text]

[chara_mod  name="コタニ"  time="200"  cross="true"  storage="chara/3/kotani-5.png"  ]
[name_kotani]

[tb_start_text mode=1 ]
あぁいいですよ。それ、前に来てた人が持ってたヤツだよ。[p]
もうしばらく帰ってきてないらしいし、ほとんど初期化されてたから、[r]きっと誰かの為に置いていったんだよ。[p]
履歴は無いけど、ID情報とかは残ってるから、すぐ使えるよ。[p]
[_tb_end_text]

[name_clear]

[tb_start_text mode=1 ]
使っていいかはわからないが、無いと不便なのは間違いない。[r]しばらく借りておこう。[p]
[_tb_end_text]

[tb_image_hide  time="0"  ]
[tb_image_show  time="0"  storage="default/item-frame.png"  width="424"  height="424"  x="818"  y="60"  _clickable_img=""  name="img_27"  ]
[tb_image_show  time="1000"  storage="default/phone2.png"  width="215"  height="379"  x="918"  y="94"  _clickable_img=""  name="img_27"  ]
[name_clear]

[tb_start_text mode=1 ]
少し触ってみたが、アプリなどは最低限だ。[r]そして、この端末には１つのフォルダを残して、データが何も残っていない。[p]
IDは[font color=#FFF100]  ＜Sabrina109＞ [resetfont] 。[r]持ち主はどうしてこれを残していったのだろうか？[p]
[_tb_end_text]

[tb_image_hide  time="1000"  ]
[chara_mod  name="コタニ"  time="200"  cross="true"  storage="chara/3/kotani-5.png"  ]
[name_kotani]

[tb_start_text mode=1 ]
それじゃあ、また明日ね。[r]今日は８時間もあの駐車場で待ってたからクタクタなのよ。[p]
あと必要なものとかある？明日、用意しておくからさ。[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
それより教えてほしいことがある。[p]
[_tb_end_text]

[glink  color="black"  storage="chapter104.ks"  size="25"  text="コタニについて"  x="100"  y="100"  width=""  height=""  _clickable_img=""  autopos="true"  target="*Q1"  ]
[glink  color="black"  storage="chapter104.ks"  size="25"  text="この端末の持ち主について"  autopos="true"  target="*Q2"  ]
[glink  color="black"  storage="chapter104.ks"  size="25"  text="残されたフォルダについて"  target="*Q3"  ]
[glink  color="black"  storage="chapter104.ks"  size="25"  text="自分がこの街に来た理由"  target="*Q4"  ]
[s  ]
*Q1

[name_you]

[tb_start_text mode=1 ]
コタニについて少し教えてくれ。[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
僕はコタニ。クリスチャンホーム出身でクリスチャン４世になるかな。[p]
趣味は最近だとビリヤード。[r]上手くはないよ、２週間前に始めたんだからね。[p]
で、この前プレイ中に急に連絡が来て、君を迎えるように言われたんだよ。[p]
それから今日は８時間も車の中にいて、もう背中がバキバキだよ。[r]到着日だけじゃなくて、到着時刻ぐらい教えてくれても良いのにね？[p]
[_tb_end_text]

[name_you]

[tb_start_text mode=1 ]
そうだったのか…それはすまなかった。とにかく、ありがとう。[p]
[_tb_end_text]

[jump  storage="chapter104.ks"  target="*common"  ]
*Q2

[name_you]

[tb_start_text mode=1 ]
前にこの端末を持っていた人って、どんな人だった？[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
あぁ、前にここに住んでた人だよ。[r]遠くから来ていたらしいけど、いなくなっちゃったらしい。[p]
僕は直接会ったことはないから、あんまりわかんないね。[r]色んな人をケアしたり、祈ったりしてたらしいけど…。[p]
僕も会いたかったけど、今どこにいるんだろうね？[r]何かわかったら、すぐ知らせるよ。[p]
[_tb_end_text]

[jump  storage="chapter104.ks"  target="*common"  ]
*Q3

[name_you]

[tb_start_text mode=1 ]
端末に残っているデータフォルダがある。[r]このフォルダについて何か知ってるか？[p]
[_tb_end_text]

[name_kotani]

[tb_start_text mode=1 ]
あぁ、パスワードがかかって開かないっぽいんだよね、それ。[p]
データ整理がされたっぽいけど、そのフォルダだけはずっと残ってたんだよ。[r]大事なものとか入ってるのかもね。[p]
[_tb_end_text]

[jump  storage="chapter104.ks"  target="*common"  ]
*Q4

[name_you]

[tb_start_text mode=1 ]
自分が何故、この街に遣わされたのかよくわからないんだ。[p]
何か、俺について聞かされていないか…？[p]
[_tb_end_text]

[chara_mod  name="コタニ"  time="200"  cross="true"  storage="chara/3/kotani-3.png"  ]
[name_kotani]

[tb_start_text mode=1 ]
それが何も聞かされていないんだよ、不思議だよねぇ。[r]なんか大事な人が来るって聞いたけど、それ以外はほとんどないね。[p]
でも、きっと神様が必要としてる人なんだってのはすぐわかったよ。[r]だから、僕は助けてあげたいと思った。それぐらいかな。[p]
[_tb_end_text]

[jump  storage="chapter104.ks"  target="*common"  ]
*common

[chara_mod  name="コタニ"  time="200"  cross="true"  storage="chara/3/kotani-5.png"  ]
[name_kotani]

[tb_start_text mode=1 ]
まぁ、明日ゆっくり話をしようよ。[r]その端末のアドレス帳に僕を登録してあるから、寂しくなったら連絡してよ。[p]
じゃあね、シャローム！！[p]
[_tb_end_text]

[playse  volume="100"  time="0"  buf="0"  storage="front-door-open.mp3"  fadein="false"  ]
[chara_hide  name="コタニ"  time="1000"  wait="true"  pos_mode="true"  ]
[name_clear]

[tb_start_text mode=1 ]
コタニはそそくさと出て行って、自分は１人部屋に残されてしまった。[p]
自分は明日から何をしたら良いのだろうか？[r]とりあえず、明日はこの街を探索してみよう。[p]
コタニか…。今のところ、彼は信用してもいい。[r]俺はそんな気がした。[p]
眠気もピークだ…今日はゆっくり休もう。[p]
[_tb_end_text]

[tb_hide_message_window  ]
[jump  storage="chapter105.ks"  target=""  ]

# robosys2026
このリポジトリは2026年のロボットシステム学の講義で利用するリポジトリです。いくつかのソフトウェアパッケージを公開しています。   

# calc コマンド  
![test](https://github.com/terimayowasabi/robosys2026/actions/workflows/test.yml/badge.svg)

- 標準入力から読み込んだ数式を計算する。  

- インストール方法  
  1. GitHub上で **[robosys2026](https://github.com/terimayowasabi/robosys2026 "robosys2026")** のリポジトリのCode からURLをコピーする。  
  
  2. 自身の環境に合った以下のコマンドを実行し、リポジトリをクローンする。  
     - HTTPS: `git clone https://github.com/terimayowasabi/robosys2026.git`  
     - SSH: `git clone git@github.com:terimayowasabi/robosys2026.git`  
     - GitHub CLI: `gh repo clone terimayowasabi/robosys2026`  
  
  3. `cd robosys2026` でrobosys2026へ移動。  
  
  4. calc の実行権限がない場合、`chmod +x calc` で権限を付与する。  
  
- 入力
  - `$ echo "数式" | ./calc` で利用できる。
  - ファイルからの入力 `$ .calc < ファイル名` も利用可能。
    - 入力は行ごとに別の式として計算される。
``` 
$ echo "2+3*4" | ./calc
14.0

$ cat input.txt
5+2
-5
ans+2
+3
)
3+2
 
$ ./calc < input.txt
7.0
-5.0
-3.0
ValueError
ValueError
5.0

```
  

- 注意事項
  - 数式に含まれる空白は読み飛ばして計算を行う。
```
$ echo "2 + 3" | ./calc
5.0
```


- 四則演算
  - 加算には " + " 減算には " - " 乗算 " * " 除算には " / " を使用することで計算できる。
```
$ echo "5+3" | ./calc
8.0

$ echo "8-3" | ./calc
5.0

$ echo "2*3" | ./calc
6.0

$ echo "4/2" | ./calc
2.0
```

- 括弧の優先処理
  - 括弧は " ( ) " のみ利用できる。
  - 暗黙の乗算は利用できる。
  
```
$ echo "2*(2+3)"| ./calc
10.0

$ echo "10/(2*(2+3))" | ./calc
1.0

$ echo "2*(2+3)-3*(1+2)" | ./calc
1.0

$ echo "2(2+3)-3(1+2)" | ./calc
1.0

$ echo "(2+3)(2+3)" | ./calc
25.0
```

- 三角関数と逆三角関数
  - sin, cos, tan, asin (arcsin), acos (acos), atan (arctan) が利用できる。
  - 三角関数はsin(度数)、度数の計算が必要ない場合はsin度数で利用できる。
  - 逆三角関数はasin(数値)、またはarcsin(数値)で利用できる。
    - asin とacos の数値x は、定義域-1 < x < 1 の範囲で利用できる。
```
$ echo "sin(90)" | ./calc
1.0

$ echo "cos(10+35)" | ./calc
0.7071067811865476

$ echo "tan(10-10)" | ./calc
0 

$ echo "cos45" | ./calc
0.7071067811865476

$ echo "asin(0.5)" | ./calc
30.000000000000004

$ echo "acos-1" | ./calc
180.0

$ echo arctan(1)" | ./calc
45.0
```

- 累乗と平方根
  - 累乗は " ^ " または " ** " で利用できる。
```
$ echo "-2^2" | ./calc
-4.0

$ echo "2**3" | ./calc
8.0

$ echo "(-2)^(2+2)" | ./calc
16.0
```
  - 平方根は " ^0.5 " または " **0.5 " 、" root " で利用できる。
```
$ echo "4^0.5" | ./calc
2.0

$ echo "9**0.5" | ./calc
3.0

$ echo "root16" | ./calc
4.0

$ echo asin(0.5)^2" | ./calc
900.0000000000002
```
  
## 必要なソフトウェア
- Python
  - テスト済みバージョン: 3.10 ~ 3.14  

## テスト環境
- Ubuntu 24.04 LTS  


## ライセンス
- このソフトウェアパッケージは、3条項BSDライセンスの下、再頒布および使用が許可されます。
- このパッケージのコードの一部は、下記のスライド（CC BY-SA 4.0 by Taro Suzuki）のものを、
  本人の許可を得て自身の著作としたものです。
  - https://github.com/tarolab-cit/lectures/tree/main/robosys2026
- © 2026 Tomoya Suzuki

# robosys2026
このリポジトリは2026年のロボットシステム学の講義で利用するリポジトリです。いくつかのソフトウェアパッケージを公開しています。   

## calc コマンド  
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
  
### 入力方法
- `$ echo "数式" | ./calc` で一つの数式を計算できる。 
  ``` 
  $ echo "2+3*4" | ./calc
  14.0
  ```  
- `$ ./calc < file` , `printf "数式\n数式\n" | ./calc` で複数行の数式を計算できる。
  - 行ごとに別の数式として計算します。
  - 一つ前の行の答えは`ans` で利用できます。
  ```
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
  
  $ printf "2\nans+3" | ./calc
  2.0
  5.0
  ```  

- `./calc` で起動することで対話モードで利用もできます。
  - 対話モードはCtrl+D または、`end` を入力することで終了します。  
  - 計算の答えは`ans` で利用できる。
  - 対話中にEnter を押すことで連続計算の状態をリセットできる。
    - リセット前の計算の答えは`ans` で利用できる。
  ```
  $ ./calc
  2+3
  5.0
  end
  $
    
  $ ./calc
  2+3
  5.0-2     #出力5.0 にそのまま入力の-2 を追加
  3.0*ans   #出力3.0 にそのまま入力のans (上式の答え)を追加
  9.0       #Ctrl+D を押して終了
  $
    
  $ ./calc
  2+3
  5.0       #Enter を押す
  -2+3
  1.0       #Enter を押す
  ans+2     #リセット前のans(1.0)を利用
  3.0end
  $
  ```  

### 注意事項
- 数式に含まれる空白は読み飛ばして計算を行う。
  ```
  $ echo "2 + 3" | ./calc
  5.0
  ```   
- `ans` は初期値0 になっている。
  ```
  $ echo "ans" | ./calc
  0
  ``` 
- 出力は小数第４位で四捨五入され、小数第３位まで表示される。
  ```
  $ echo "1.1115" | ./calc
  1.112
  
  $ echo "-1.1115" | ./calc
  -1.112
  ``` 
  
### 四則演算
- 加算には`+` 減算には`-` 乗算には`*` 除算には`/` を使用することで計算できる。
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

### 括弧の優先処理
- 括弧は` ( ) ` のみ利用できる。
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

### 三角関数と逆三角関数
- `sin, cos, tan, asin (arcsin), acos (arccos), atan (arctan)` が利用できる。
- 三角関数は`sin(度数)` 、度数の計算が必要ない場合は`sin度数` で利用できる。
- 逆三角関数は`asin(数値)` 、または`arcsin(数値)` 、数値の計算が必要ない場合は`asin数値` 、または`arcsin数値` で利用できる。
  - `asin(x)` と`acos(x)` の数値x は、定義域-1 ≤ x ≤ 1 の範囲で利用できる。 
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
  
  $ echo "arctan(1)" | ./calc
  45.0
  ```
    
### 累乗と平方根
- 累乗は`^` または`**` で利用できる。
  ```
  $ echo "-2^2" | ./calc
  -4.0
  
  $ echo "2**3" | ./calc
  8.0
  
  $ echo "(-2)^(2+2)" | ./calc
  16.0
  ```    
- 平方根は`^0.5` または`**0.5` 、`root` で利用できる。
  ```
  $ echo "4^0.5" | ./calc
  2.0
  
  $ echo "9**0.5" | ./calc
  3.0
  
  $ echo "root16" | ./calc
  4.0
  
  $ echo "asin(0.5)^2" | ./calc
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

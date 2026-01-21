import 'dart:ffi';

  int swapNumber( int number){
    int q = number == 0 ? 1 : 0;
    return q;
  }



  bool checkLetters(String srt) {
    srt=srt.toLowerCase();
    srt=srt.replaceAll(' ', '');

    Set letters ={};
    for(int i=0;i<srt.length;i++){
      letters.add(srt[i]);
    }
    return letters.length==26;
  }






void countLetters(String str) {
  Map<String , int> map={};
  for(int i=0;i<str.length;i++){
    String leter=str[i];

    if (map.containsKey(leter)){
      map[leter]= map[leter]!+1;
    }else{
      map[leter]=1;
    }
}
print(map);
    
}

Map<String , int> countLetters1(String str) {
  Map<String , int> map={};
  for(int i=0;i<str.length;i++){
    String leter=str[i];

    if (map.containsKey(leter)){
      map[leter]= map[leter]!+1;
    }else{
      map[leter]=1;
    }
}
return map;
    
}

void countLetterssort(String str){
   Map<String , int> map=countLetters1(str);

   List<String> leterList =map.keys.toList();
   leterList.sort();

   for (String leter  in leterList) {
     print("$leter : ${map[leter]}");
   }
}


void main(){
print(swapNumber(0));
print(swapNumber(1));

print(checkLetters("toosmallword"));
print(checkLetters("abcdefghijklmNOPQRSTUVWXYZ"));
print(checkLetters("The quick brown fox jumps over three meter and betterthan a lazy dog"));

countLetters("mississippi");
countLetters("successful");
countLetters("irresistibility");

countLetterssort("successful");
countLetterssort("espresso");


}
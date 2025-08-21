#include <stdio.h>
#include <time.h>
int main(){
srand(time(NULL));
FILE *fp;
int isCrocodile;
int length;
int weight;
int webedFeet;
int vShapedJaw;
int wideUpperJaw;
int i;
fp=fopen("reptili.txt","w");
fprintf(fp,"Type,Length,Weight,webedFeet,vShapedJaw,wideUpperJaw\n");
for(i=0;i<200;i++){
    isCrocodile=rand() % 2;
    if(isCrocodile){
        length=rand() %11 + 10;
        weight=rand() %1700 + 300;
        webedFeet=0;
        vShapedJaw=1;
        wideUpperJaw=0;
        fprintf(fp,"Crocodile,%d,%d,%d,%d,%d\n",length,weight,webedFeet,vShapedJaw,wideUpperJaw);
    }
    else{
        length=rand() %5 + 8;
        weight=rand() %401 + 400;
        webedFeet=1;
        vShapedJaw=0;
        wideUpperJaw=1;
        fprintf(fp,"Alligator,%d,%d,%d,%d,%d\n",length,weight,webedFeet,vShapedJaw,wideUpperJaw);

    }




}
fclose(fp);
return 0;
}

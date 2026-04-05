## Ödev-2 için temel R kodları çalışması
## Çalışma dizinimizi görmek için getwd() komutunu kullanıyoruz
getwd()

## getwd() komutunun konsol çıktısı [1] "/cloud/project" olarak
## görülmüştür.Kendi lokal diskimizde veya başka bir uzantıda çalışmak 
## istersek setwd() komutu ile yol seçebiliyoruz

#############################################################
## Kare alma fonksiyonu oluşturma
kare_alma<-function(x){return(x^2)}
print(kare_alma(3))

## kare_alma fonksiyonu konsol çıktısı > print(kare_alma(3)) [1] 9 olarak görülmüştür

##############################################################

## Bir veri setini R programına çekmek için read.csv fonksiyonunu kullanıyoruz
ik_veri<-read.csv("https://raw.githubusercontent.com/ryankarlos/Human-Resource-Analytics/refs/heads/master/Original_Kaggle_Dataset/HR_comma_sep.csv")

## Githubda bulunan bir insan kaynakları veri setini read.csv komutu ile ik_veri isimli değişkene çektik

##############################################################

## Verinin genel görünüşü için head() komutu kullanıyoruz

head(ik_veri)

## Verinin değişkenlerini görmek için names() komutu kullanıyoruz

names(ik_veri)

## Veri setindeki değişkenlerin tipini görmek için str() komutunu kullanıyoruz

str(ik_veri)

## Veri setinin boyutları için dim() komutu kullanıyoruz

dim(ik_veri)

##############################################################

## Başlıklar türkceleştirmek için işlem yapıyoruz
## satisfaction_level İş Tatmini
## last_evaluation son değerleme
## number_project proje_sayısı
## avarage_monthly_hours aylık ortalama çalışma süresi
##time_spend_company tecrübe
##Work_accident iş kazası
## left işten ayrılma
##promotion_last_5_years 5 yıl içinde terfi
## sales satış
## salary maaş olarak değiştirilecek
##önce asıl veri setini yedekliyoruz
ik_veri_yedek<-ik_veri
names(ik_veri)<-c("is_tatmini","son_degerlendirme","proje_sayisi","ay_ort_calisma_sure",
                  "tecrube","is_kazasi","isten_ayrilma","terfi","departman","maas")
##Tekrar başlıkları kontrol ediyoruz
names(ik_veri)
##Değişiklikler yapılmıştır

##############################################################

## Veri setinin özetine bakmak için summary() fonksiyonu kullanıyoruz

summary(ik_veri)

#############################################################

## Veri setini dataframe ve tibble formatına çevirmek için tidyverse paketini yüklüyoruz

install.packages("tidyverse")
library(tidyverse)
ik_veri_df<-data.frame(ik_veri)
ik_veri_tibble<-as_tibble(ik_veri_df)

## Enviroment bölümünde ik_veri veri setinin dataframe ve tibble olarak görebiliyoruz

####################################################################################

### İşten ayrılma sütunu çekme

ik_veri_tibble$isten_ayrilma

### İşten ayrılanları ayrı bir veri olarak çekmek için filter kullanıyoruz

ayrilanlar<-ik_veri_tibble%>%filter(isten_ayrilma==1)
dim(ayrilanlar)

### dim(ayrilanlar) ile baktığımızda 3571 kişinin işten ayrıldığını görebiliyoruz

##########################################################################

### Veri setine yeni sütun eklemek için if else kullanımı 

ik_veri_tibble$tatmin_seviye<-ifelse(ik_veri_tibble$is_tatmini<0.5,"Dusuk",ifelse(ik_veri_tibble$is_tatmini>0.70,"iyi","orta"))

## Yeni sütun eklenmişmi kontrol etmek için tekrar names bakıyoruz
names(ik_veri_tibble)

library(tcltk)
library(tcltk2)

jendela = tktoplevel()
tktitle(jendela) = "STATISTIKA DESKRIPTIF DAN PROBABILITAS"

teks1 = tkfont.create(family="monofur",size=28,weight="bold")
teks2 = tkfont.create(family="courier",size=14,weight="bold")
teks3 = tkfont.create(family="courier",size=12,weight="bold")
teks4 = tkfont.create(family="monaco",size=12)
teks5 = tkfont.create(family="courier",size=12,weight="bold")
teks6 = tkfont.create(family="courier",size=12)
teks7 = tkfont.create(family="courier",size=12)

frame1 = tkframe(jendela,relief="groove",borderwidth=10,bg="#84b6ff")
frame2 = tkframe(jendela,relief="groove",borderwidth=10,bg="#d2daff")
frame3 = tkframe(jendela,relief="groove",borderwidth=10,bg="#f0dae5")
frame4 = tkframe(jendela,relief="groove",borderwidth=10,bg="#84b6ff")

tkpack(tklabel(frame1,text="PROSTATIF IS FUN",font=teks1,bg="#84b6ff"))
tkpack(tklabel(frame1,text="Enjoy And Get Knowledge From Our Program",font=teks1,bg="#84b6ff"))
tkpack(frame1,fill="both")
tkpack(tklabel(frame2,text="  ",bg="#d2daff"))
tkpack(tklabel(frame2,text="OLEH : ",font=teks3,bg="#d2daff"))
tkpack(tklabel(frame2,text="CitraWani Marthabakti         \t :  188221085",font=teks4,bg="#d2daff"))
tkpack(frame2,fill="both")
tkpack(tklabel(frame3,text="  ",bg="#f0dae5"))
tkpack(tklabel(frame3,text="DOSEN PEMBIMBING :",font=teks3,bg="#f0dae5"))
tkpack(tklabel(frame3,text="Dr. Toha Saifuddin,S.Si.,M.Si.",font=teks3,bg="#f0dae5"))
tkpack(tklabel(frame3,text="Dr. Nur Chamidah,S.Si.,M.Si.",font=teks3,bg="#f0dae5"))
tkpack(tklabel(frame3,text="Dita Amelia,S.Si.,M.Stat.",font=teks3,justify="center",bg="#f0dae5"))
tkpack(tklabel(frame3,text="  ",bg="#f0dae5"))
tkpack(frame3,fill="both")
tkpack(tklabel(frame4,text="PROGRAM STUDI S1 STATISTIKA",font=teks2,bg="#84b6ff"))
tkpack(tklabel(frame4,text="FAKULTAS SAINS DAN TEKNOLOGI",font=teks2,bg="#84b6ff"))
tkpack(tklabel(frame4,text="UNIVERSITAS AIRLANGGA",font=teks2,bg="#84b6ff"))
tkpack(tklabel(frame4,text="SURABAYA",font=teks2,bg="#84b6ff"))
tkpack(tklabel(frame4,text="2023",font=teks2,bg="#84b6ff"))
tkpack(frame4,fill="both")
#--------------------------------------------------MENU-------------------------------------------#
menu = function()
{
  tkdestroy(jendela)
  covermenu = tktoplevel()
  tktitle(covermenu) = "MAIN MENU"
  
  frame5 = tkframe(covermenu,relief="groove",borderwidth=10,bg="#84b6ff")
  frame6 = tkframe(covermenu,relief="groove",borderwidth=10,bg="#f0dae5")
  frame7 = tkframe(covermenu,relief="groove",borderwidth=10,bg="#d2daff")
  
  tkpack(tklabel(frame5,text=" ",bg="#84b6ff"))
  tkpack(tklabel(frame5,text="PROGRAM STATISTIKA DESKRIPTIF DAN PROBABILITAS",font=teks5,bg="#84b6ff"))
  tkpack(tklabel(frame5,text=" ",bg="#84b6ff"))
  tkpack(frame5,fill="both")
  tkpack(tklabel(frame6,text=" ",bg="#f0dae5"))
  tkpack(tklabel(frame6,text=" ",bg="#f0dae5"))
  tkpack(tklabel(frame6,text="Pilih menu 'Statistika deskriptif' untuk Perhitungan Statistika Deskriptif",font=teks6,bg="#f0dae5"))
  tkpack(tklabel(frame6,text="Pilih menu 'Probabilitas' untuk Perhitungan Probabilitas",font=teks6,bg="#f0dae5"))
  tkpack(tklabel(frame6,text="Pilih menu 'HELP' untuk cara input dan impor data, materi, cara penggunaan, contoh soal",font=teks6,bg="#f0dae5"))
  tkpack(tklabel(frame6,text=" ",bg="#f0dae5"))
  tkpack(tklabel(frame6,text=" ",bg="#f0dae5"))
  tkpack(frame6,fill="both")
  
  tutupmenu = function()
  {
    tkdestroy(covermenu)
    tkmessageBox(message="TERIMAKASIH TELAH MENGGUNAKAN PROGRAM KAMI :)")
  }
  keluarmenu = tkbutton(frame7,text="KELUAR",font=teks6,bg="#d2daff",command=tutupmenu)
  tkpack(frame7,fill="both")
  tkpack(keluarmenu,padx=8,pady=8,side="bottom")
  tkpack(frame7,padx=8,pady=8,side="bottom")
  
  #MENU PILIHAN PERHITUNGAN
  topmenu=tkmenu(covermenu)
  submenu=tkmenu(covermenu)
  tkconfigure(covermenu,menu=topmenu)
  menu1 = tkmenu(topmenu,tearoff=FALSE)
  menu2 = tkmenu(topmenu,tearoff=FALSE)
  menu3 = tkmenu(topmenu,tearoff=FALSE)
  sm21 = tkmenu(submenu,tearoff=FALSE)
  sm22 = tkmenu(submenu,tearoff=FALSE)
  sm23 = tkmenu(submenu,tearoff=FALSE)
  #--------------------------------------------------STATISTIKA DESKRIPTIF-------------------------------------------# 
  tkadd(topmenu,"cascade",label="STATISTIKA DESKRIPTIF",menu=menu1)
  
  #Tombol Input
  sdinput<-function()
  {
    library(tcltk)
    jendela1=tktoplevel(bg="white")
    tktitle(jendela1)="Statistika Deskriptif"
    teks1<-tkfont.create(family="cambria",size=15,weight="bold")
    teks2<-tkfont.create(family="cambria",size=10)
    teks3<-tkfont.create(family="cambria",size=12)
    tkgrid(tklabel(jendela1,text="PROGRAM ",font=teks1,fg= "black",bg="white"))
    tkgrid(tklabel(jendela1,text="STATISTIKA DESKRIPTIF",font=teks1,fg= "black",bg="white"))
    tkgrid(tklabel(jendela1,text=" ",bg="white"))
    
    variabel<-function()
    {
      library(tcltk)
      jendvar<-tktoplevel(bg="white")
      tktitle(jendvar)="Variabel"
      tkgrid(tklabel(jendvar,text="STATISTIKA DESKRIPTIF",font=teks1,fg= "black",bg="white"))
      tkgrid(tklabel(jendvar,text=" ",bg="white"))
      tkgrid(tklabel(jendvar,text="Masukkan nama variabel 1", font=teks3,bg="white"))
      input.var1<-tclVar(" ")
      eb1<-tkentry(jendvar,width="100",textvariable=input.var1)
      tkgrid(eb1)
      tkgrid(tklabel(jendvar,text=" ",bg="white"))
      tkgrid(tklabel(jendvar,text="Masukkan nama variabel 2", font=teks3,bg="white"))
      input.var2<-tclVar(" ")
      eb2<-tkentry(jendvar,width="100",textvariable=input.var2)
      tkgrid(eb2)
      tkgrid(tklabel(jendvar,text=" ",bg="white"))
      fungsi_OK=function()
      {
        tabel=edit(data.frame())
        
        n=length(tabel$var1)
        j=sum(tabel$var1)
        minim=min(tabel$var1)
        maxim=max(tabel$var1)
        range=maxim-minim
        frekuensi=table(tabel$var1)
        r=sum(tabel$var1)/n
        med=median.default(tabel$var1)
        s2=var(tabel$var1)
        s=sqrt(var(tabel$var1))
        
        n1=length(tabel$var2)
        j1=sum(tabel$var2)
        minim1=min(tabel$var2)
        maxim1=max(tabel$var2)
        range1=maxim1-minim1
        frekuensi1=table(tabel$var2)
        r1=sum(tabel$var2)/n
        med1=median.default(tabel$var2)
        s21=var(tabel$var2)
        s1=sqrt(var(tabel$var2))
        
        analisis=function()
        {
          jendela2=tktoplevel(bg="white")
          tkwm.title(jendela2, "Hasil Analisis")
          tkgrid(tklabel(jendela2,text=" STATISTIKA DESKRIPTIF ",font=teks1,fg= "black",bg="white"),sticky="n")
          
          library(tcltk)
          
          teks2=tkfont.create(family="times",weight="bold",size=12)
          teks3=tkfont.create(family="cambria",size=12)
          
          var.respon<-as.character(tclvalue(input.var1))
          
          tkgrid(tklabel(jendela2,text=" ",bg="white"))
          tkgrid(tklabel(jendela2,text=paste("Variabel",var.respon),font=teks2,fg= "black",bg="white"))
          tkgrid(tklabel(jendela2,text=paste(" Ukuran Data\t\t: ",n),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Jumlah Data\t\t: ",round(j,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Nilai Minimum Data\t\t: ",round(minim,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Nilai Maximum Data\t\t: ",round(maxim,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Nilai Range Data\t\t: ",round(range,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Nilai Modus Data\t\t: ",as.numeric(names(frekuensi)[frekuensi == max(frekuensi)])),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Nilai Median Data\t\t: ",round(med,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Rata-rata Data\t\t: ",round(r,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Varians Data\t\t: ",round(s2,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Simpangan Baku Data\t: ",round(s,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=" ",bg="white"))
          
          var.prediktor<-as.character(tclvalue(input.var2))
          
          tkgrid(tklabel(jendela2,text=" ",bg="white"))
          tkgrid(tklabel(jendela2,text=paste("Variabel",var.prediktor),font=teks2,fg= "black",bg="white"))
          tkgrid(tklabel(jendela2,text=paste(" Ukuran Data\t\t: ",n1),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Jumlah Data\t\t: ",round(j1,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Nilai Minimum Data\t\t: ",round(minim1,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Nilai Maximum Data\t\t: ",round(maxim1,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Nilai Range Data\t\t: ",round(range1,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Nilai Modus Data\t\t: ",as.numeric(names(frekuensi1)[frekuensi1 == max(frekuensi1)])),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Nilai Median Data\t\t: ",round(med1,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Rata-rata Data\t\t: ",round(r1,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Varians Data\t\t: ",round(s21,3)),font=teks3,bg="white"),sticky="w")
          tkgrid(tklabel(jendela2,text=paste(" Simpangan Baku Data\t: ",round(s1,3)),font=teks3,bg="white"),sticky="w")
          
          
          tkgrid(tklabel(jendela2,text=" ",bg="white"))
          tt<-tkbutton(jendela2,text="KEMBALI",font=teks3,fg="white",bg="#d2daff",command=function()tkdestroy(jendela2))
          tkgrid(tt)
          tkgrid(tklabel(jendela2,text=" ",bg="white"))
        }
        
        tombolnext=tkbutton(jendvar,text="HASIL ANALISIS",font=teks2,command=analisis, fg="white",bg="#d2daff")
        tkgrid(tombolnext,padx=5,pady=5)
        tkgrid(tklabel(jendvar,text=" ",bg="white"))
      } 
      
      tkgrid(tklabel(jendvar,text=" ",bg="white"))
      tombolOK=tkbutton(jendvar,text="INPUT",font=teks3,command=fungsi_OK,fg="white",bg="#d2daff")
      tkgrid(tombolOK)
      tkgrid(tklabel(jendvar,text=" ",bg="white"))
    }
    tkgrid(tklabel(jendela1,text=" ",bg="white"))
    tkgrid(tklabel(jendela1,text=" ",bg="white"))
    tkgrid(tklabel(jendela1,text=" ",bg="white"))
    tombolOK=tkbutton(jendela1,text="OK",font=teks3,command=variabel,fg="white",bg="#d2daff")
    tkgrid(tombolOK)
    tkgrid(tklabel(jendela1,text=" ",bg="white"))
  }
  tkadd(menu1, "cascade",label="Input data", command= sdinput)
  
  #Tombol Impor
  sdimport<-function()
  {
    library(tcltk)
    jendela1=tktoplevel(bg="white")
    tktitle(jendela1)<-"Statistika Deskriptif"
    teks1<-tkfont.create(family="cambria",size=15,weight="bold")
    teks2<-tkfont.create(family="cambria",size=10)
    teks3<-tkfont.create(family="cambria",size=12)
    teks4<-tkfont.create(family="cambria",size=12,weight="bold")
    
    tkgrid(tklabel(jendela1,text="Masukkan Data Excel",font=teks4,fg= "#d2daff",bg="white"))
    tkgrid(tklabel(jendela1,text="Format file harus dalam bentuk .xlsx",font=teks4,bg="white"))
    tkgrid(tklabel(jendela1,text="Data pada kolom pertama dan baris pertama diberi nama variabel",font=teks4,bg="white"))
    
    fungsitabel1=function()
    {
      tkdestroy(jendela1)
      require(tcltk)
      jendela2=tktoplevel(bg="white")
      tktitle(jendela2)<-"Import Data"
      teks1=tkfont.create(family="cambria",weight="bold",size=15)
      teks2=tkfont.create(family="times",weight="bold",size=12)
      teks3=tkfont.create(family="cambria",size=12)
      
      tkgrid(tklabel(jendela2,text="Statistika Deskriptif ",font=teks1,fg="#d2daff",bg="white"),sticky="n")
      tkgrid(tklabel(jendela2,text=" Data yang digunakan : ",font=teks3,bg="white"),sticky="n")
      
      library(readxl)
      tclRequire("Tktable")
      upload=read_excel(file.choose(),col_names = TRUE)
      M=as.matrix(upload)
      
      TableView=function(dsn,dig=2)
      { 
        require(tcltk) 
        tclarray1=tclArray() 
        for (i in 0:(dim(dsn)[1]))
        { 
          for (j in 0:(dim(dsn)[2]-1))
          { 
            if (i==0)
            { 
              tclarray1[[i,j]]=colnames(dsn)[j+1] 
            }
            else
            { 
              tem=dsn[i,j+1] 
              tclarray1[[i,j]]=ifelse(is.na(tem),".", 
                                      ifelse(is.numeric(tem),round(tem,digits=dig), 
                                             as.character(tem))) 
            } 
          } 
        } 
        return (tclarray1) 
      }
      
      temptable=TableView(upload)
      table1=tkwidget(jendela2,"table",variable=temptable,rows=dim(upload)[1]+1,
                      cols=dim(upload)[2],titlerows=1,selectmode="extended",colwidth=12)
      tkgrid(table1,pady=20,padx=30)
      
      
      fungsi_OK <- function() {
        x <- as.numeric(M[, 1])
        n <- length(x)
        j <- sum(x)
        minim <- min(x)
        maxim <- max(x)
        range <- maxim - minim
        frekuens <- table(x)
        r <- sum(x) / n
        med <- median.default(x)
        s2 <- var(x)
        s <- sqrt(var(x))
        
        y <- as.numeric(M[, 2]) 
        n1 <- length(y)
        j1 <- sum(y)
        minim1 <- min(y)
        maxim1 <- max(y)
        range1 <- maxim1 - minim1
        frekuens1 <- table(y)
        r1 <- sum(y) / n1
        med1 <- median.default(y)
        s21 <- var(y)
        s1 <- sqrt(var(y))
        
        require(tcltk)
        jendela2 <- tktoplevel(bg = "white")
        tkwm.title(jendela2, "Hasil Analisis")
        tkgrid(tklabel(jendela2, text = " ", bg = "white"))
        
        tkgrid(tklabel(jendela2, text = " STATISTIKA DESKRIPTIF ", font = teks1, fg = "#d2daff", bg = "white"), sticky = "n")
        
        nama.respon <- as.character(colnames(M)[1])
        nama.prediktor <- as.character(colnames(M)[2])
        
        tkgrid(tklabel(jendela2, text = " ", bg = "white"))
        tkgrid(tklabel(jendela2, text = paste("Variabel", nama.respon), font = teks2, fg = "#d2daff", bg = "white"))
        tkgrid(tklabel(jendela2, text = paste(" Ukuran Data\t\t: ", round(n, 12)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Jumlah Data\t\t: ", round(j, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Nilai Minimum Data\t\t: ", round(minim, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Nilai Maximum Data\t\t: ", round(maxim, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Nilai Range Data\t\t: ", round(range, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Nilai Median Data\t\t: ", round(med, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Rata-rata Data\t\t: ", round(r, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Varians Data\t\t: ", round(s2, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Simpangan Baku Data\t: ", round(s, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = " ", bg = "white"))
        
        tkgrid(tklabel(jendela2, text = paste("Variabel", nama.prediktor), font = teks2, fg = "#d2daff", bg = "white"))
        tkgrid(tklabel(jendela2, text = paste(" Ukuran Data\t\t: ", round(n1, 12)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Jumlah Data\t\t: ", round(j1, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Nilai Minimum Data\t\t: ", round(minim1, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Nilai Maximum Data\t\t: ", round(maxim1, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Nilai Range Data\t\t: ", round(range1, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Nilai Median Data\t\t: ", round(med1, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Rata-rata Data\t\t: ", round(r1, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Varians Data\t\t: ", round(s21, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = paste(" Simpangan Baku Data\t: ", round(s1, 3)), font = teks3, bg = "white"), sticky = "w")
        tkgrid(tklabel(jendela2, text = " ", bg = "white"))
        
        selesai <- tkbutton(jendela2, text = "KELUAR", font = teks4, fg = "white", bg = "#d2daff", command = function() tkdestroy(jendela2))
        tkgrid(selesai, padx = 5, pady = 5, sticky = "n")
        tkgrid(tklabel(jendela2, text = " ", bg = "white"))
      }
      
      tkgrid(tklabel(jendela2,text=" ",bg="white"))
      tombol.OK2<-tkbutton(jendela2,text="HASIL ANALISIS",command=fungsi_OK,bg="#d2daff",font=teks4,fg="white")
      tkgrid(tombol.OK2)
      tkgrid(tklabel(jendela2,text=" ",bg="white"))
      
      selesai=tkbutton(jendela2,text="KELUAR",font=teks4,fg="white",bg="#d2daff",command=function()tkdestroy(jendela2))
      tkgrid(selesai,padx=5,pady=5,sticky="n")
      tkgrid(tklabel(jendela2,text=" ",bg="white"))
    }
    
    tkgrid(tklabel(jendela1,text=" ",bg="white"))
    tombol.OK2<-tkbutton(jendela1,text="MASUKKAN DATA",command=fungsitabel1,bg="#d2daff",font=teks4,fg="white")
    tkgrid(tombol.OK2)
    tkgrid(tklabel(jendela1,text=" ",bg="white"))
  }
  tkadd(menu1, "cascade", label="Import data", command= sdimport)
  #--------------------------------------------------PROBABILITAS-------------------------------------------#
  #Menu Awal Probabilitas
  tkadd(topmenu,"cascade",label="PROBABILITAS",menu=menu2)
  tkadd(menu2,"cascade",label="Diskret",menu=sm22)
  tkadd(menu2,"cascade",label="Kontinu",menu=sm23)
  #--------------------------------------------------Distribusi Kontinu-------------------------------------------#
  
  #Distribusi Normal
  distnormal = function()
  {
    library(tcltk2)
    a = tktoplevel()
    tktitle(a) = "Distribusi Normal"
    
    #x yang ingin dicari
    x_1 = tclVar(" ")
    eb1 = tkentry(a, width="20", textvariable=x_1)
    tkgrid(tklabel(a, text="Input x :"), eb1, sticky="w")
    
    #mean
    mean = tclVar(" ")
    eb2 = tkentry(a, width="20", textvariable=mean)
    tkgrid(tklabel(a, text="Mean (Rata-Rata) :"), eb2, sticky="w")
    
    #simpangan baku
    sd = tclVar(" ")
    eb3 = tkentry(a, width="20", textvariable=sd)
    tkgrid(tklabel(a, text="Standar deviasi :"), eb3, sticky="w")
    tkgrid(tklabel(a,text="(Simpangan baku)"),sticky="w")
    
    #peluang kumulatif
    pkum = tclVar(" ")
    eb4=tkentry(a,width="20",textvariable=pkum)
    tkgrid(tklabel(a,text="Peluang kumulatif:"),eb4,sticky="w")
    tkgrid(tklabel(a,text="(optional untuk invers cdf)"),sticky="w")
    
    fungsitabel1 = function()
    {
      n1 = as.numeric(tclvalue(x_1))
      library(tcltk)
      library(tcltk2)
      d = tktoplevel()
      tktitle(d) = "Input nilai x"
      
      tkgrid(tklabel(d ,text="MASUKKAN DATA"))
      
      # input tabel 1
      tclRequire("Tktable")
      bar1 = as.numeric(tclvalue(x_1))
      kol = 1
      wadah1 = matrix(0, bar1, kol)
      x1 = matrix(0, bar1, kol)
      isitabel1 = tclArray()
      
      for (i in 0:bar1)
      {
        for (j in 0:kol)
        {
          isitabel1[[i, j]] = wadah1[i, j]
        }
      }
      
      isitabel1[[0, 0]] = "x"
      
      tabel1 = tkwidget(d, "table", variable=isitabel1, rows=(bar1+1), cols=(kol), titlerows=1, selectmode="extended", colwidth=10, background="#d2daff")
      tkconfigure(tabel1, selectmode="extended", rowseparator="\"\n\"", colseparator="\"\t\"")
      tkgrid(tabel1, sticky="n")
      
      input1 = function()
      {
        x1 = matrix(0, bar1, kol)
        
        for (i in 1:bar1)
        {
          for (j in 1:kol)
          {
            x1[i, j] = as.numeric(isitabel1[[i, j-1]])
          }
        }
        
        x1 = as.numeric(x1)
        hasil <- function() {
          tkgrid(tklabel(d,text = "Hasil Probabilitas"))
          
          pdf = numeric(length(x1))
          cdf = numeric(length(x1))
          
          teksA = tktext(d,width = 80, height = 10, yscrollcommand=function(...)tkset(scroll,...))
          scroll= tkscrollbar(d,orient = "vertical",command=function(...)tkyview(teksA,...))
          tkgrid(teksA, scroll, sticky = "news")
          tkgrid.rowconfigure(d, teksA, weight = 1)
          tkgrid.columnconfigure(d, teksA, weight = 1)
          tkinsert(teksA,"end", paste(""))
          for (i in seq_along(x1)){
            pdf[i] = dnorm(x1[i], as.numeric(tclvalue(mean)), as.numeric(tclvalue(sd)))
            cdf[i] = pnorm(x1[i], as.numeric(tclvalue(mean)), as.numeric(tclvalue(sd)))
            invcdf=qnorm(as.numeric(tclvalue(pkum)), as.numeric(tclvalue(mean)), as.numeric(tclvalue(sd)))
            tkinsert(teksA, "1.0", paste("x = ", x1[i], "|pdf =", round(pdf[i],8),"\t","|  cdf =", round(cdf[i],8),"|\n----------------------------------------\n"))
          }
          tkinsert(teksA,"end", paste("invcdf=", round(invcdf,8)))
        }
        hasil()
      }
      
      analisis = tkbutton(d, text="Hasil", bg="#d2daff", command=input1)
      tkgrid(analisis, padx=5, pady=5) 
    }
    
    InputData = tkbutton(a,text="Input Data",bg="#d2daff",command = fungsitabel1)
    tkgrid(InputData, padx=5, pady=5)
  }
  
  #Distribusi F
  distff <- function(){
    library(tcltk2)
    a = tktoplevel()
    tktitle(a) = "Distribusi F"
    
    #x yang ingin dicari
    x_1 = tclVar(" ")
    eb1 = tkentry(a, width="20", textvariable=x_1)
    tkgrid(tklabel(a, text="Input x :"), eb1, sticky="w")
    
    #derajat bebas pembilang
    df1 = tclVar(" ")
    eb2 = tkentry(a, width="20", textvariable=df1)
    tkgrid(tklabel(a, text="Derajat bebas 1 :"), eb2, sticky="w")
    
    #derajat bebas penyebut
    df2 = tclVar(" ")
    eb3 = tkentry(a, width="20", textvariable=df2)
    tkgrid(tklabel(a, text="Derajat bebas 2 :"), eb3, sticky="w")
    
    #peluang kumulatif
    pkum = tclVar(" ")
    eb3=tkentry(a,width="20",textvariable=pkum)
    tkgrid(tklabel(a,text="Peluang kumulatif:"),eb3,sticky="w")
    tkgrid(tklabel(a,text="(optional untuk invers cdf)"),sticky="w")
    
    fungsitabel1 = function()
    {
      n1 = as.numeric(tclvalue(x_1))
      library(tcltk)
      library(tcltk2)
      d = tktoplevel()
      tktitle(d) = "Input nilai x"
      
      tkgrid(tklabel(d ,text="MASUKKAN DATA"))
      
      # input tabel 1
      tclRequire("Tktable")
      bar1 = as.numeric(tclvalue(x_1))
      kol = 1
      wadah1 = matrix(0, bar1, kol)
      x1 = matrix(0, bar1, kol)
      isitabel1 = tclArray()
      
      for (i in 0:bar1)
      {
        for (j in 0:kol)
        {
          isitabel1[[i, j]] = wadah1[i, j]
        }
      }
      
      isitabel1[[0, 0]] = "x"
      
      tabel1 = tkwidget(d, "table", variable=isitabel1, rows=(bar1+1), cols=(kol), titlerows=1, selectmode="extended", colwidth=10, background="#d2daff")
      tkconfigure(tabel1, selectmode="extended", rowseparator="\"\n\"", colseparator="\"\t\"")
      tkgrid(tabel1, sticky="n")
      
      input1 = function()
      {
        x1 = matrix(0, bar1, kol)
        
        for (i in 1:bar1)
        {
          for (j in 1:kol)
          {
            x1[i, j] = as.numeric(isitabel1[[i, j-1]])
          }
        }
        
        x1 = as.numeric(x1)
        hasil <- function() {
          tkgrid(tklabel(d,text = "Hasil Probabilitas"))
          
          pdf = numeric(length(x1))
          cdf = numeric(length(x1))
          
          teksA = tktext(d,width = 80, height = 10, yscrollcommand=function(...)tkset(scroll,...))
          scroll= tkscrollbar(d,orient = "vertical",command=function(...)tkyview(teksA,...))
          tkgrid(teksA, scroll, sticky = "news")
          tkgrid.rowconfigure(d, teksA, weight = 1)
          tkgrid.columnconfigure(d, teksA, weight = 1)
          tkinsert(teksA,"end", paste(""))
          for (i in seq_along(x1)){
            pdf[i] = df(x1[i], as.numeric(tclvalue(df1)), as.numeric(tclvalue(df2)))
            cdf[i] = pf(x1[i], as.numeric(tclvalue(df1)), as.numeric(tclvalue(df2)))
            invcdf=qf(as.numeric(tclvalue(pkum)), as.numeric(tclvalue(df1)), as.numeric(tclvalue(df2)))
            tkinsert(teksA, "1.0", paste("x = ", x1[i], "|pdf =", round(pdf[i],8),"\t","|  cdf =", round(cdf[i],8),"|\n----------------------------------------\n"))
          }
          tkinsert(teksA,"end", paste("invcdf=", round(invcdf,8)))
        }
        hasil()
      }
      
      analisis = tkbutton(d, text="Hasil", bg="#d2daff", command=input1)
      tkgrid(analisis, padx=5, pady=5) 
    }
    
    InputData = tkbutton(a,text="Input Data",bg="#d2daff",command = fungsitabel1)
    tkgrid(InputData, padx=5, pady=5)
  }
  
  #Distribusi Chisquare
  chisq <- function(){
    library(tcltk2)
    a = tktoplevel()
    tktitle(a) = "Distribusi Chi-Square"
    
    #x yang ingin dicari
    x_1 = tclVar(" ")
    eb1 = tkentry(a, width="20", textvariable=x_1)
    tkgrid(tklabel(a, text="Masukkan x :"), eb1, sticky="w")
    
    #derajat bebas chi-square
    df = tclVar(" ")
    eb2 = tkentry(a, width="20", textvariable=df)
    tkgrid(tklabel(a, text="Derajat bebas :"), eb2, sticky="w")
    
    #peluang kumulatif
    pkum = tclVar(" ")
    eb3=tkentry(a,width="20",textvariable=pkum)
    tkgrid(tklabel(a,text="Peluang kumulatif:"),eb3,sticky="w")
    tkgrid(tklabel(a,text="(optional untuk invers cdf)"),sticky="w")
    
    fungsitabel1 = function()
    {
      n1 = as.numeric(tclvalue(x_1))
      library(tcltk)
      library(tcltk2)
      d = tktoplevel()
      tktitle(d) = "Input nilai x"
      
      tkgrid(tklabel(d ,text="MASUKKAN DATA"))
      
      # input tabel 1
      tclRequire("Tktable")
      bar1 = as.numeric(tclvalue(x_1))
      kol = 1
      wadah1 = matrix(0, bar1, kol)
      x1 = matrix(0, bar1, kol)
      isitabel1 = tclArray()
      
      for (i in 0:bar1)
      {
        for (j in 0:kol)
        {
          isitabel1[[i, j]] = wadah1[i, j]
        }
      }
      
      isitabel1[[0, 0]] = "x"
      
      tabel1 = tkwidget(d, "table", variable=isitabel1, rows=(bar1+1), cols=(kol), titlerows=1, selectmode="extended", colwidth=10, background="#d2daff")
      tkconfigure(tabel1, selectmode="extended", rowseparator="\"\n\"", colseparator="\"\t\"")
      tkgrid(tabel1, sticky="n")
      
      input1 = function()
      {
        x1 = matrix(0, bar1, kol)
        
        for (i in 1:bar1)
        {
          for (j in 1:kol)
          {
            x1[i, j] = as.numeric(isitabel1[[i, j-1]])
          }
        }
        
        x1 = as.numeric(x1)
        hasil <- function() {
          tkgrid(tklabel(d,text = "Hasil Probabilitas"))
          
          pdf = numeric(length(x1))
          cdf = numeric(length(x1))
          
          teksA = tktext(d,width = 80, height = 10, yscrollcommand=function(...)tkset(scroll,...))
          scroll= tkscrollbar(d,orient = "vertical",command=function(...)tkyview(teksA,...))
          tkgrid(teksA, scroll, sticky = "news")
          tkgrid.rowconfigure(d, teksA, weight = 1)
          tkgrid.columnconfigure(d, teksA, weight = 1)
          tkinsert(teksA,"end", paste(""))
          for (i in seq_along(x1)){
            pdf[i] = dchisq(x1[i], as.numeric(tclvalue(df)))
            cdf[i] = pchisq(x1[i], as.numeric(tclvalue(df)))
            invcdf=qchisq(as.numeric(tclvalue(pkum)), as.numeric(tclvalue(df)))
            tkinsert(teksA, "1.0", paste("x = ", x1[i], "|pdf =", round(pdf[i],8),"\t","|  cdf =", round(cdf[i],8),"|\n----------------------------------------\n"))
          }
          tkinsert(teksA,"end", paste("invcdf=", round(invcdf,8)))
        }
        hasil()
      }
      
      analisis = tkbutton(d, text="Hasil", bg="#d2daff", command=input1)
      tkgrid(analisis, padx=5, pady=5) 
    }
    
    InputData = tkbutton(a,text="Input Data",bg="#d2daff",command = fungsitabel1)
    tkgrid(InputData, padx=5, pady=5)
  }
  
  #Distribusi Seragam Kontinu
  kontinu = function()
  {
    library(tcltk2)
    a = tktoplevel()
    tktitle(a) = "Distribusi Seragam Kontinu"
    #x yang ingin dicari
    x_1 = tclVar(" ")
    eb1 = tkentry(a, width="20", textvariable=x_1)
    tkgrid(tklabel(a, text="Masukkan x :"), eb1, sticky="w")
    
    #nilai minimum yang ingin dicari
    nr = tclVar(" ")
    eb2 = tkentry(a,width="20",textvariable=nr)
    tkgrid(tklabel(a,text="Nilai minimum :"),eb2,sticky="w")
    
    #nilai maksimum yang ingin dicari
    prob = tclVar(" ")
    eb3 = tkentry(a, width="20", textvariable=prob)
    tkgrid(tklabel(a, text= "Nilai maksimum:"), eb3, sticky="w")
    
    #peluang kumulatif
    pkum = tclVar(" ")
    eb4=tkentry(a,width="20",textvariable=pkum)
    tkgrid(tklabel(a,text="Peluang kumulatif:"),eb4,sticky="w")
    tkgrid(tklabel(a,text="(optional untuk invers cdf)"),sticky="w")
    
    fungsitabel1 = function()
    {
      n1 = as.numeric(tclvalue(x_1))
      library(tcltk)
      library(tcltk2)
      d = tktoplevel()
      tktitle(d) = "Input nilai x"
      
      tkgrid(tklabel(d ,text="MASUKKAN DATA"))
      
      # input tabel 1
      tclRequire("Tktable")
      bar1 = as.numeric(tclvalue(x_1))
      kol = 1
      wadah1 = matrix(0, bar1, kol)
      x1 = matrix(0, bar1, kol)
      isitabel1 = tclArray()
      
      for (i in 0:bar1)
      {
        for (j in 0:kol)
        {
          isitabel1[[i, j]] = wadah1[i, j]
        }
      }
      
      isitabel1[[0, 0]] = "x"
      
      tabel1 = tkwidget(d, "table", variable=isitabel1, rows=(bar1+1), cols=(kol), titlerows=1, selectmode="extended", colwidth=10, background="#d2daff")
      tkconfigure(tabel1, selectmode="extended", rowseparator="\"\n\"", colseparator="\"\t\"")
      tkgrid(tabel1, sticky="n")
      
      input1 = function()
      {
        x1 = matrix(0, bar1, kol)
        
        for (i in 1:bar1)
        {
          for (j in 1:kol)
          {
            x1[i, j] = as.numeric(isitabel1[[i, j-1]])
          }
        }
        
        x1 = as.numeric(x1)
        hasil <- function() {
          tkgrid(tklabel(d,text = "Hasil Probabilitas"))
          
          pdf = numeric(length(x1))
          cdf = numeric(length(x1))
          
          teksA = tktext(d,width = 80, height = 10, yscrollcommand=function(...)tkset(scroll,...))
          scroll= tkscrollbar(d,orient = "vertical",command=function(...)tkyview(teksA,...))
          tkgrid(teksA, scroll, sticky = "news")
          tkgrid.rowconfigure(d, teksA, weight = 1)
          tkgrid.columnconfigure(d, teksA, weight = 1)
          tkinsert(teksA,"end", paste(""))
          for (i in seq_along(x1)){
            pdf[i] = dunif(x1[i],as.numeric(tclvalue(nr)), as.numeric(tclvalue(prob)),log = FALSE)
            cdf[i] = punif(x1[i],as.numeric(tclvalue(nr)), as.numeric(tclvalue(prob)),lower.tail = TRUE, log.p = FALSE)
            invcdf=qunif(as.numeric(tclvalue(pkum)), as.numeric(tclvalue(nr)), as.numeric(tclvalue(prob)))
            tkinsert(teksA, "1.0", paste("x = ", x1[i], "|pdf =", round(pdf[i],8),"\t","|  cdf =", round(cdf[i],8),"|\n----------------------------------------\n"))
          }
          tkinsert(teksA,"end", paste("invcdf=", round(invcdf,8)))
        }
        hasil()
      }
      
      analisis = tkbutton(d, text="Hasil", bg="#d2daff", command=input1)
      tkgrid(analisis, padx=5, pady=5) 
    }
    
    InputData = tkbutton(a,text="Input Data",bg="#d2daff",command = fungsitabel1)
    tkgrid(InputData, padx=5, pady=5)
  }
  
  #Distribusi T 
  disT <- function(){
    library(tcltk2)
    a = tktoplevel()
    tktitle(a) = "Distribusi T"
    
    #x yang ingin dicari
    x_1 = tclVar(" ")
    eb1 = tkentry(a, width="20", textvariable=x_1)
    tkgrid(tklabel(a, text="Input x :"), eb1, sticky="w")
    
    #derajat bebas
    df = tclVar(" ")
    eb2 = tkentry(a, width="20", textvariable=df)
    tkgrid(tklabel(a, text="Derajat Bebas :"), eb2, sticky="w")
    
    #peluang kumulatif
    pkum = tclVar(" ")
    eb3=tkentry(a,width="20",textvariable=pkum)
    tkgrid(tklabel(a,text="Peluang kumulatif:"),eb3,sticky="w")
    tkgrid(tklabel(a,text="(optional untuk invers cdf)"),sticky="w")
    
    fungsitabel1 = function()
    {
      n1 = as.numeric(tclvalue(x_1))
      library(tcltk)
      library(tcltk2)
      d = tktoplevel()
      tktitle(d) = "Input nilai x"
      
      tkgrid(tklabel(d ,text="MASUKKAN DATA"))
      
      # input tabel 1
      tclRequire("Tktable")
      bar1 = as.numeric(tclvalue(x_1))
      kol = 1
      wadah1 = matrix(0, bar1, kol)
      x1 = matrix(0, bar1, kol)
      isitabel1 = tclArray()
      
      for (i in 0:bar1)
      {
        for (j in 0:kol)
        {
          isitabel1[[i, j]] = wadah1[i, j]
        }
      }
      
      isitabel1[[0, 0]] = "x"
      
      tabel1 = tkwidget(d, "table", variable=isitabel1, rows=(bar1+1), cols=(kol), titlerows=1, selectmode="extended", colwidth=10, background="#d2daff")
      tkconfigure(tabel1, selectmode="extended", rowseparator="\"\n\"", colseparator="\"\t\"")
      tkgrid(tabel1, sticky="n")
      
      input1 = function()
      {
        x1 = matrix(0, bar1, kol)
        
        for (i in 1:bar1)
        {
          for (j in 1:kol)
          {
            x1[i, j] = as.numeric(isitabel1[[i, j-1]])
          }
        }
        
        x1 = as.numeric(x1)
        hasil <- function() {
          tkgrid(tklabel(d,text = "Hasil Probabilitas"))
          
          pdf = numeric(length(x1))
          cdf = numeric(length(x1))
          
          teksA = tktext(d,width = 80, height = 10, yscrollcommand=function(...)tkset(scroll,...))
          scroll= tkscrollbar(d,orient = "vertical",command=function(...)tkyview(teksA,...))
          tkgrid(teksA, scroll, sticky = "news")
          tkgrid.rowconfigure(d, teksA, weight = 1)
          tkgrid.columnconfigure(d, teksA, weight = 1)
          tkinsert(teksA,"end", paste(""))
          for (i in seq_along(x1)){
            pdf[i] = dt(x1[i], as.numeric(tclvalue(df)))
            cdf[i] = pt(x1[i], as.numeric(tclvalue(df)))
            invcdf=qt(as.numeric(tclvalue(pkum)), as.numeric(tclvalue(df)))
            tkinsert(teksA, "1.0", paste("x = ", x1[i], "|pdf =", round(pdf[i],8),"\t","|  cdf =", round(cdf[i],8),"|\n----------------------------------------\n"))
          }
          tkinsert(teksA,"end", paste("invcdf=", round(invcdf,8)))
        }
        hasil()
      }
      
      analisis = tkbutton(d, text="Hasil", bg="#d2daff", command=input1)
      tkgrid(analisis, padx=5, pady=5) 
    }
    
    InputData = tkbutton(a,text="Input Data",bg="#d2daff",command = fungsitabel1)
    tkgrid(InputData, padx=5, pady=5)
  }
  
  #--------------------------------------------------Distribusi Diskret-------------------------------------------#
  #Distribusi Poisson
  pois = function()
  {
    library(tcltk2)
    a = tktoplevel()
    tktitle(a) = "Distribusi Poisson"
    #x yang ingin dicari
    x_1 = tclVar(" ")
    eb1 = tkentry(a, width="20", textvariable=x_1)
    tkgrid(tklabel(a, text="Input k :"), eb1, sticky="w")
    
    #mean(rata-rata)
    prob = tclVar(" ")
    eb2 = tkentry(a, width="20", textvariable=prob)
    tkgrid(tklabel(a, text="Mean :"), eb2, sticky="w")
    
    #peluang kumulatif
    pkum = tclVar(" ")
    eb3=tkentry(a,width="20",textvariable=pkum)
    tkgrid(tklabel(a,text="Peluang kumulatif:"),eb3,sticky="w")
    tkgrid(tklabel(a,text="(optional untuk invers cdf)"),sticky="w")
    
    fungsitabel1 = function()
    {
      n1 = as.numeric(tclvalue(x_1))
      library(tcltk)
      library(tcltk2)
      d = tktoplevel()
      tktitle(d) = "Input nilai x"
      
      tkgrid(tklabel(d ,text="MASUKKAN DATA"))
      
      # input tabel 1
      tclRequire("Tktable")
      bar1 = as.numeric(tclvalue(x_1))
      kol = 1
      wadah1 = matrix(0, bar1, kol)
      x1 = matrix(0, bar1, kol)
      isitabel1 = tclArray()
      
      for (i in 0:bar1)
      {
        for (j in 0:kol)
        {
          isitabel1[[i, j]] = wadah1[i, j]
        }
      }
      
      isitabel1[[0, 0]] = "x"
      
      tabel1 = tkwidget(d, "table", variable=isitabel1, rows=(bar1+1), cols=(kol), titlerows=1, selectmode="extended", colwidth=10, background="#d2daff")
      tkconfigure(tabel1, selectmode="extended", rowseparator="\"\n\"", colseparator="\"\t\"")
      tkgrid(tabel1, sticky="n")
      
      input1 = function()
      {
        x1 = matrix(0, bar1, kol)
        
        for (i in 1:bar1)
        {
          for (j in 1:kol)
          {
            x1[i, j] = as.numeric(isitabel1[[i, j-1]])
          }
        }
        
        x1 = as.numeric(x1)
        hasil <- function() {
          tkgrid(tklabel(d,text = "Hasil Probabilitas"))
          
          pdf = numeric(length(x1))
          cdf = numeric(length(x1))
          
          teksA = tktext(d,width = 80, height = 10, yscrollcommand=function(...)tkset(scroll,...))
          scroll= tkscrollbar(d,orient = "vertical",command=function(...)tkyview(teksA,...))
          tkgrid(teksA, scroll, sticky = "news")
          tkgrid.rowconfigure(d, teksA, weight = 1)
          tkgrid.columnconfigure(d, teksA, weight = 1)
          tkinsert(teksA,"end", paste(""))
          for (i in seq_along(x1)){
            pdf[i] = dpois(x1[i], as.numeric(tclvalue(prob)), log=FALSE)
            cdf[i] = ppois(x1[i], as.numeric(tclvalue(prob)), lower.tail=TRUE, log.p=FALSE)
            invcdf=qpois(as.numeric(tclvalue(pkum)), as.numeric(tclvalue(prob)))
            tkinsert(teksA, "1.0", paste("x = ", x1[i], "|pdf =", round(pdf[i],8),"\t","|  cdf =", round(cdf[i],8),"|\n----------------------------------------\n"))
          }
          tkinsert(teksA,"end", paste("invcdf=", round(invcdf,8)))
        }
        hasil()
      }
      
      analisis = tkbutton(d, text="Hasil", bg="#d2daff", command=input1)
      tkgrid(analisis, padx=5, pady=5) 
    }
    
    InputData = tkbutton(a,text="Input Data",bg="#d2daff",command = fungsitabel1)
    tkgrid(InputData, padx=5, pady=5)
  }
  
  #Distribsi Geometrik
  geom = function()
  {
    library(tcltk2)
    a = tktoplevel()
    tktitle(a) = "Distribusi Geometrik"
    
    #x yang ingin dicari
    x_1 = tclVar(" ")
    eb1 = tkentry(a, width="20", textvariable=x_1)
    tkgrid(tklabel(a, text="Input x :"), eb1, sticky="w")
    
    #peluang kejadian (event probability)
    prob = tclVar(" ")
    eb2 = tkentry(a, width="20", textvariable=prob)
    tkgrid(tklabel(a, text="Peluang kejadian :"), eb2, sticky="w")
    
    #peluang kumulatif
    pkum = tclVar(" ")
    eb3=tkentry(a,width="20",textvariable=pkum)
    tkgrid(tklabel(a,text="Peluang kumulatif:"),eb3,sticky="w")
    tkgrid(tklabel(a,text="(optional untuk invers cdf)"),sticky="w")
    
    fungsitabel1 = function()
    {
      n1 = as.numeric(tclvalue(x_1))
      library(tcltk)
      library(tcltk2)
      d = tktoplevel()
      tktitle(d) = "Input nilai x"
      
      tkgrid(tklabel(d ,text="MASUKKAN DATA"))
      
      # input tabel 1
      tclRequire("Tktable")
      bar1 = as.numeric(tclvalue(x_1))
      kol = 1
      wadah1 = matrix(0, bar1, kol)
      x1 = matrix(0, bar1, kol)
      isitabel1 = tclArray()
      
      for (i in 0:bar1)
      {
        for (j in 0:kol)
        {
          isitabel1[[i, j]] = wadah1[i, j]
        }
      }
      
      isitabel1[[0, 0]] = "x"
      
      tabel1 = tkwidget(d, "table", variable=isitabel1, rows=(bar1+1), cols=(kol), titlerows=1, selectmode="extended", colwidth=10, background="#d2daff")
      tkconfigure(tabel1, selectmode="extended", rowseparator="\"\n\"", colseparator="\"\t\"")
      tkgrid(tabel1, sticky="n")
      
      input1 = function()
      {
        x1 = matrix(0, bar1, kol)
        
        for (i in 1:bar1)
        {
          for (j in 1:kol)
          {
            x1[i, j] = as.numeric(isitabel1[[i, j-1]])
          }
        }
        
        x1 = as.numeric(x1)
        hasil <- function() {
          tkgrid(tklabel(d,text = "Hasil Probabilitas"))
          
          pdf = numeric(length(x1))
          cdf = numeric(length(x1))
          
          teksA = tktext(d,width = 80, height = 10, yscrollcommand=function(...)tkset(scroll,...))
          scroll= tkscrollbar(d,orient = "vertical",command=function(...)tkyview(teksA,...))
          tkgrid(teksA, scroll, sticky = "news")
          tkgrid.rowconfigure(d, teksA, weight = 1)
          tkgrid.columnconfigure(d, teksA, weight = 1)
          tkinsert(teksA,"end", paste(""))
          for (i in seq_along(x1)){
            pdf[i] <- (1 - as.numeric(tclvalue(prob)))^(x1[i] - 1) * as.numeric(tclvalue(prob))
            cdf[i] <- 1 - (1 - as.numeric(tclvalue(prob)))^x1[i]
            invcdf=qgeom(as.numeric(tclvalue(pkum)), as.numeric(tclvalue(prob)))
            tkinsert(teksA, "1.0", paste("x = ", x1[i], "|pdf =", round(pdf[i],8),"\t","|  cdf =", round(cdf[i],8),"|\n----------------------------------------\n"))
          }
          tkinsert(teksA,"end", paste("invcdf=", round(invcdf,8)))
        }
        hasil()
      }
      
      analisis = tkbutton(d, text="Hasil", bg="#d2daff", command=input1)
      tkgrid(analisis, padx=5, pady=5) 
    }
    
    InputData = tkbutton(a,text="Input Data",bg="#d2daff",command = fungsitabel1)
    tkgrid(InputData, padx=5, pady=5)
  }
  
  #Distribusi Binomial
  binom <- function(){
    a = tktoplevel()
    library(tcltk2)
    tktitle(a) = "Distribusi Binomial"
    #x yang ingin dicari
    x_1 = tclVar(" ")
    eb1 = tkentry(a, width="20", textvariable=x_1)
    tkgrid(tklabel(a, text="Masukkan nilai x :"), eb1, sticky="w")
    
    #nilai Probabilitas
    prob = tclVar(" ")
    eb2 = tkentry(a, width="20", textvariable=prob)
    tkgrid(tklabel(a, text="Peluang kejadian :"), eb2, sticky="w")
    
    #banyak n
    perc=tclVar(" ")
    eb3 = tkentry(a, width="20",textvariable=perc)
    tkgrid(tklabel(a,text="Jumlah percobaan (n) :"),eb3,sticky="w")
    
    #peluang kumulatif
    pkum = tclVar(" ")
    eb4=tkentry(a,width="20",textvariable=pkum)
    tkgrid(tklabel(a,text="Peluang kumulatif:"),eb4,sticky="w")
    tkgrid(tklabel(a,text="(optional untuk invers cdf)"),sticky="w")
    
    fungsitabel1 = function()
    {
      n1 = as.numeric(tclvalue(x_1))
      library(tcltk)
      library(tcltk2)
      d = tktoplevel()
      tktitle(d) = "Input nilai x"
      
      tkgrid(tklabel(d ,text="MASUKKAN DATA"))
      
      # input tabel 1
      tclRequire("Tktable")
      bar1 = as.numeric(tclvalue(x_1))
      kol = 1
      wadah1 = matrix(0, bar1, kol)
      x1 = matrix(0, bar1, kol)
      isitabel1 = tclArray()
      
      for (i in 0:bar1)
      {
        for (j in 0:kol)
        {
          isitabel1[[i, j]] = wadah1[i, j]
        }
      }
      
      isitabel1[[0, 0]] = "x"
      
      tabel1 = tkwidget(d, "table", variable=isitabel1, rows=(bar1+1), cols=(kol), titlerows=1, selectmode="extended", colwidth=10, background="#d2daff")
      tkconfigure(tabel1, selectmode="extended", rowseparator="\"\n\"", colseparator="\"\t\"")
      tkgrid(tabel1, sticky="n")
      
      input1 = function()
      {
        x1 = matrix(0, bar1, kol)
        
        for (i in 1:bar1)
        {
          for (j in 1:kol)
          {
            x1[i, j] = as.numeric(isitabel1[[i, j-1]])
          }
        }
        
        x1 = as.numeric(x1)
        hasil <- function() {
          tkgrid(tklabel(d,text = "Hasil Probabilitas"))
          
          pdf = numeric(length(x1))
          cdf = numeric(length(x1))
          
          teksA = tktext(d,width = 80, height = 10, yscrollcommand=function(...)tkset(scroll,...))
          scroll= tkscrollbar(d,orient = "vertical",command=function(...)tkyview(teksA,...))
          tkgrid(teksA, scroll, sticky = "news")
          tkgrid.rowconfigure(d, teksA, weight = 1)
          tkgrid.columnconfigure(d, teksA, weight = 1)
          tkinsert(teksA,"end", paste(""))
          for (i in seq_along(x1)){
            pdf[i] = dbinom(x1[i],as.numeric(tclvalue(perc)), as.numeric(tclvalue(prob)),log = FALSE)
            cdf[i] = pbinom(x1[i],as.numeric(tclvalue(perc)), as.numeric(tclvalue(prob)),lower.tail = TRUE, log.p = FALSE)
            invcdf=qbinom(as.numeric(tclvalue(pkum)), as.numeric(tclvalue(perc)), as.numeric(tclvalue(prob)))
            tkinsert(teksA, "1.0", paste("x = ", x1[i], "|pdf =", round(pdf[i],8),"\t","|  cdf =", round(cdf[i],8),"|\n----------------------------------------\n"))
          }
          tkinsert(teksA,"end", paste("invcdf=", round(invcdf,8)))
        }
        hasil()
      }
      
      analisis = tkbutton(d, text="Hasil", bg="#d2daff", command=input1)
      tkgrid(analisis, padx=5, pady=5) 
    }
    
    InputData = tkbutton(a,text="Input Data",bg="#d2daff",command = fungsitabel1)
    tkgrid(InputData, padx=5, pady=5)
  }
  
  #Distribusi Binomial Negatif 
  binom.negatif = function()
  {
    library(tcltk2)
    a = tktoplevel()
    tktitle(a) = "Distribusi Binomial Negatif"
    
    #x yang ingin dicari
    x_1 = tclVar(" ")
    eb1 = tkentry(a, width="20", textvariable=x_1)
    tkgrid(tklabel(a, text="Masukkan x :"), eb1, sticky="w")
    
    #banyak kejadian yang diinginkan
    nr = tclVar(" ")
    eb2 = tkentry(a,width="20",textvariable=nr)
    tkgrid(tklabel(a,text="Banyak Ulangan :"),eb2,sticky="w")
    
    #peluang kejadian
    prob = tclVar(" ")
    eb3 = tkentry(a, width="20", textvariable=prob)
    tkgrid(tklabel(a, text= "Peluang kejadian:"), eb3, sticky="w")
    
    #peluang kumulatif
    pkum = tclVar(" ")
    eb4=tkentry(a,width="20",textvariable=pkum)
    tkgrid(tklabel(a,text="Peluang kumulatif:"),eb4,sticky="w")
    tkgrid(tklabel(a,text="(optional untuk invers cdf)"),sticky="w")
    
    fungsitabel1 = function()
    {
      n1 = as.numeric(tclvalue(x_1))
      library(tcltk)
      library(tcltk2)
      d = tktoplevel()
      tktitle(d) = "Input nilai x"
      
      tkgrid(tklabel(d ,text="MASUKKAN DATA"))
      
      # input tabel 1
      tclRequire("Tktable")
      bar1 = as.numeric(tclvalue(x_1))
      kol = 1
      wadah1 = matrix(0, bar1, kol)
      x1 = matrix(0, bar1, kol)
      isitabel1 = tclArray()
      
      for (i in 0:bar1)
      {
        for (j in 0:kol)
        {
          isitabel1[[i, j]] = wadah1[i, j]
        }
      }
      
      isitabel1[[0, 0]] = "x"
      
      tabel1 = tkwidget(d, "table", variable=isitabel1, rows=(bar1+1), cols=(kol), titlerows=1, selectmode="extended", colwidth=10, background="#d2daff")
      tkconfigure(tabel1, selectmode="extended", rowseparator="\"\n\"", colseparator="\"\t\"")
      tkgrid(tabel1, sticky="n")
      
      input1 = function()
      {
        x1 = matrix(0, bar1, kol)
        
        for (i in 1:bar1)
        {
          for (j in 1:kol)
          {
            x1[i, j] = as.numeric(isitabel1[[i, j-1]])
          }
        }
        
        x1 = as.numeric(x1)
        hasil <- function() {
          tkgrid(tklabel(d,text = "Hasil Probabilitas"))
          
          pdf = numeric(length(x1))
          cdf = numeric(length(x1))
          
          teksA = tktext(d,width = 80, height = 10, yscrollcommand=function(...)tkset(scroll,...))
          scroll= tkscrollbar(d,orient = "vertical",command=function(...)tkyview(teksA,...))
          tkgrid(teksA, scroll, sticky = "news")
          tkgrid.rowconfigure(d, teksA, weight = 1)
          tkgrid.columnconfigure(d, teksA, weight = 1)
          tkinsert(teksA,"end", paste(""))
          for (i in seq_along(x1)){
            pdf[i] = choose(x1[i]-1, as.numeric(tclvalue(nr))-1) * (as.numeric(tclvalue(prob))^as.numeric(tclvalue(nr))) * ((1 - as.numeric(tclvalue(prob)))^(x1[i] - as.numeric(tclvalue(nr))))
            cdf[i] = cdf[i] = sum(dnbinom(0:(x1[i] - as.numeric(tclvalue(nr))), size = as.numeric(tclvalue(nr)), prob = as.numeric(tclvalue(prob))))
            invcdf=qnbinom(as.numeric(tclvalue(pkum)),as.numeric(tclvalue(nr)), as.numeric(tclvalue(prob)))
            tkinsert(teksA, "1.0", paste("x = ", x1[i], "|pdf =", round(pdf[i],8),"\t","|  cdf =", round(cdf[i],8),"|\n----------------------------------------\n"))
          }
          tkinsert(teksA,"end", paste("invcdf=", round(invcdf,8)))
        }
        hasil()
      }
      
      analisis = tkbutton(d, text="Hasil", bg="#d2daff", command=input1)
      tkgrid(analisis, padx=5, pady=5) 
    }
    
    InputData = tkbutton(a,text="Input Data",bg="#d2daff",command = fungsitabel1)
    tkgrid(InputData, padx=5, pady=5)
  }
  
  #Distribusi Hipergeometrik  
  hyper = function()
  {
    library(tcltk2)
    a = tktoplevel()
    tktitle(a) = "Distribusi Hipergeometrik"
    
    #x yang ingin dicari
    x_1 = tclVar(" ")
    eb1 = tkentry(a, width="20", textvariable=x_1)
    tkgrid(tklabel(a, text="Masukkan  x :"), eb1, sticky="w")
    
    #nilai m
    spop = tclVar(" ")
    eb2 = tkentry(a, width="20", textvariable=spop)
    tkgrid(tklabel(a, text="Ukuran populasi total:"), eb2, sticky="w")
    
    #nilai k
    tri = tclVar(" ")
    eb4 = tkentry(a, width="20",textvariable=tri)
    tkgrid(tklabel(a,text="Jumlah keberhasilan dalam populasi (M) :"),eb4,sticky="w")
    
    #banyak n
    fpop = tclVar(" ")
    eb3 = tkentry(a, width="20",textvariable=fpop)
    tkgrid(tklabel(a,text="Ukuran Sampel :"),eb3,sticky="w")
    
    pkum = tclVar(" ")
    eb5=tkentry(a,width="20",textvariable=pkum)
    tkgrid(tklabel(a,text="Peluang kumulatif:"),eb5,sticky="w")
    tkgrid(tklabel(a,text="(optional untuk invers cdf)"),sticky="w")
    
    fungsitabel1 = function()
    {
      n1 = as.numeric(tclvalue(x_1))
      library(tcltk)
      library(tcltk2)
      d = tktoplevel()
      tktitle(d) = "Input nilai x"
      
      tkgrid(tklabel(d ,text="MASUKKAN DATA"))
      
      # input tabel 1
      tclRequire("Tktable")
      bar1 = as.numeric(tclvalue(x_1))
      kol = 1
      wadah1 = matrix(0, bar1, kol)
      x1 = matrix(0, bar1, kol)
      isitabel1 = tclArray()
      
      for (i in 0:bar1)
      {
        for (j in 0:kol)
        {
          isitabel1[[i, j]] = wadah1[i, j]
        }
      }
      
      isitabel1[[0, 0]] = "x"
      
      tabel1 = tkwidget(d, "table", variable=isitabel1, rows=(bar1+1), cols=(kol), titlerows=1, selectmode="extended", colwidth=10, background="#d2daff")
      tkconfigure(tabel1, selectmode="extended", rowseparator="\"\n\"", colseparator="\"\t\"")
      tkgrid(tabel1, sticky="n")
      
      input1 = function()
      {
        x1 = matrix(0, bar1, kol)
        
        for (i in 1:bar1)
        {
          for (j in 1:kol)
          {
            x1[i, j] = as.numeric(isitabel1[[i, j-1]])
          }
        }
        
        x1 = as.numeric(x1)
        hasil <- function() {
          tkgrid(tklabel(d,text = "Hasil Probabilitas"))
          
          pdf = numeric(length(x1))
          cdf = numeric(length(x1))
          
          teksA = tktext(d,width = 80, height = 10, yscrollcommand=function(...)tkset(scroll,...))
          scroll= tkscrollbar(d,orient = "vertical",command=function(...)tkyview(teksA,...))
          tkgrid(teksA, scroll, sticky = "news")
          tkgrid.rowconfigure(d, teksA, weight = 1)
          tkgrid.columnconfigure(d, teksA, weight = 1)
          tkinsert(teksA,"end", paste(""))
          for (i in seq_along(x1)){
            pdf[i] = dhyper(x1[i], as.numeric(tclvalue(tri)), as.numeric(tclvalue(spop)) - as.numeric(tclvalue(tri)), as.numeric(tclvalue(fpop)))
            cdf[i] = phyper(x1[i], as.numeric(tclvalue(tri)), as.numeric(tclvalue(spop)) - as.numeric(tclvalue(tri)), as.numeric(tclvalue(fpop)))
            invcdf=qhyper(as.numeric(tclvalue(pkum)), as.numeric(tclvalue(spop)), as.numeric(tclvalue(tri)) , as.numeric(tclvalue(fpop)))
            tkinsert(teksA, "1.0", paste("x = ", x1[i], "|pdf =", round(pdf[i],8),"\t","|  cdf =", round(cdf[i],8),"|\n----------------------------------------\n"))
          }
          tkinsert(teksA,"end", paste("invcdf=", round(invcdf,8)))
        }
        hasil()
      }
      
      analisis = tkbutton(d, text="Hasil", bg="#d2daff", command=input1)
      tkgrid(analisis, padx=5, pady=5) 
    }
    
    InputData = tkbutton(a,text="Input Data",bg="#d2daff",command = fungsitabel1)
    tkgrid(InputData, padx=5, pady=5)
  }
  
  #Tampilan Distribusi Kontinu
  tkadd(sm23,"cascade",label="Seragam Kontinu",command=kontinu)
  tkadd(sm23, "command", label = "Normal", command = distnormal)
  tkadd(sm23, "command", label = "T", command = disT)
  tkadd(sm23, "command", label = "F", command=distff)
  tkadd(sm23, "command", label = "Chisquare", command=chisq)
  
  #Tampilan Distribusi Diskret
  tkadd(sm22,"cascade",label="Binomial",command=binom)
  tkadd(sm22,"cascade",label="Hipergeometrik",command=hyper)
  tkadd(sm22,"cascade",label="Poisson",command=pois)
  tkadd(sm22,"cascade",label="Binomial Negatif",command=binom.negatif)
  tkadd(sm22,"cascade",label="Geometrik",command=geom) 
  #--------------------------------------------------MENU HELP-------------------------------------------#
  #cara input dan impor bagi pengguna
  carainputimpor<-function()
  {
    require(tcltk)
    jendela6<-tktoplevel(bg="white")
    tktitle(jendela6)<-"Bantuan Cara Input Data"
    
    teks1<-tkfont.create(family="cambria",size=15,weight="bold")
    teks2<-tkfont.create(family="cambria",size=13)
    teks3<-tkfont.create(family="cambria",size=12,weight="bold")
    
    tkgrid(tklabel(jendela6,text=" ",bg="white"))
    tkgrid(tklabel(jendela6,text="LANGKAH - LANGKAH INPUT DATA",font=teks1,fg="#d2daff",bg="white"))
    tkgrid(tklabel(jendela6,text=" ",bg="white"))
    tkgrid(tklabel(jendela6,text="1. Klik pilihan menu uji yang anda butuhkan",font=teks2,bg="white"),sticky="w")
    tkgrid(tklabel(jendela6,text="2. Klik pilihan Input Data untuk memasukan data yang sudah disiapkan ",font=teks2,bg="white"),sticky="w")
    tkgrid(tklabel(jendela6,text="3. Setelah memasukan data, akan muncul hasil analisis yang diinginkan",font=teks2,bg="white"),sticky="w")
    tkgrid(tklabel(jendela6,text=" ",bg="white"))
    
    tkgrid(tklabel(jendela6,text="LANGKAH - LANGKAH IMPORT DATA",font=teks1,fg="#d2daff",bg="white"))
    tkgrid(tklabel(jendela6,text=" ",bg="white"))
    tkgrid(tklabel(jendela6,text="1. Klik pilihan menu uji yang anda butuhkan",font=teks2,bg="white"),sticky="w")
    tkgrid(tklabel(jendela6,text="2. Klik pilihan Import File untuk memasukan data yang sudah disiapkan ",font=teks2,bg="white"),sticky="w")
    tkgrid(tklabel(jendela6,text="    Note: Data yang dimasukan harus berbentuk .xlsx (Excel)",font=teks2,bg="white"),sticky="w")
    tkgrid(tklabel(jendela6,text="               Pastikan pada baris pertama berisi nama kolom",font=teks2,bg="white"),sticky="w")
    tkgrid(tklabel(jendela6,text="               Pastikan pada kolom pertama dan kedua berisi data yang akan dianalisis",font=teks2,bg="white"),sticky="w")
    tkgrid(tklabel(jendela6,text="  3. Setelah memasukan data, akan muncul hasil analisis yang diinginkan",font=teks2,bg="white"),sticky="w")
    tkgrid(tklabel(jendela6,text=" ",bg="white"))
    
    
    tt<-tkbutton(jendela6,text="KEMBALI",font=teks3,fg="white",bg="#d2daff",command=function()tkdestroy(jendela6))
    tkgrid(tt)
    tkgrid(tklabel(jendela6,text=" ",bg="white"))
  }
  
  #panduan untuk pengguna  
  userguide<-function()
  {
    require(tcltk)
    jendela11<-tktoplevel(bg="white")
    tktitle(jendela11)<-"Panduan Pengguna"
    
    teks1<-tkfont.create(family="cambria",size=15,weight="bold")
    teks2<-tkfont.create(family="cambria",size=13)
    teks3<-tkfont.create(family="cambria",size=12,weight="bold")
    
    
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
    tkgrid(tklabel(jendela11,text="Panduan Pengguna",font=teks1,fg="#d2daff",bg="white"))
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
    tkgrid(tklabel(jendela11,text="Panduan penggunaan program ini dapat dilihat pada file",font=teks2,bg="white"))
    tkgrid(tklabel(jendela11,text="   (PDF) yang dapat diunduh pada link di bawah ini:",font=teks2,bg="white"))
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
    
    openlink<-function()
    {
      browseURL("https://drive.google.com/file/d/1DtJGyc8zbOvlENGci5QQ0ebgLJhJuJoF/view?usp=drivesdk")
    }
    
    tt<-tkbutton(jendela11,text="OPEN LINK",font=teks3,fg="white",bg="#d2daff",command=openlink)
    tkgrid(tt)
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
    tt2<-tkbutton(jendela11,text="KEMBALI",font=teks3,fg="white",bg="#d2daff",command=function()tkdestroy(jendela11))
    tkgrid(tt2)
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
  }
  
  #akses materi  
  materi<-function()
  {
    require(tcltk)
    jendela11<-tktoplevel(bg="white")
    tktitle(jendela11)<-"Materi"
    
    teks1<-tkfont.create(family="cambria",size=15,weight="bold")
    teks2<-tkfont.create(family="cambria",size=13)
    teks3<-tkfont.create(family="cambria",size=12,weight="bold")
    
    
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
    tkgrid(tklabel(jendela11,text="Materi Statistika Deskriptif dan Probabilitas",font=teks1,fg="#d2daff",bg="white"))
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
    tkgrid(tklabel(jendela11,text="Materi yang ada pada program ini dapat dilihat pada file",font=teks2,bg="white"))
    tkgrid(tklabel(jendela11,text="   (PDF) yang dapat diunduh pada link di bawah ini:",font=teks2,bg="white"))
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
    
    openlink<-function()
    {
      browseURL("https://drive.google.com/file/d/1p03aAg9OqanFMY1FpLgBS5kvll2fhKdh/view?usp=drivesdk ")
    }
    
    tt<-tkbutton(jendela11,text="OPEN LINK",font=teks3,fg="white",bg="#d2daff",command=openlink)
    tkgrid(tt)
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
    tt2<-tkbutton(jendela11,text="KEMBALI",font=teks3,fg="white",bg="#d2daff",command=function()tkdestroy(jendela11))
    tkgrid(tt2)
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
  } 
  #akses contoh soal
  consol<-function()
  {
    require(tcltk)
    jendela11<-tktoplevel(bg="white")
    tktitle(jendela11)<-"Contoh Soal"
    
    teks1<-tkfont.create(family="cambria",size=15,weight="bold")
    teks2<-tkfont.create(family="cambria",size=13)
    teks3<-tkfont.create(family="cambria",size=12,weight="bold")
    
    
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
    tkgrid(tklabel(jendela11,text="Contoh Soal Statistika Deskriptif dan Probabilitas",font=teks1,fg="#d2daff",bg="white"))
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
    tkgrid(tklabel(jendela11,text="Contoh soal yang ada pada program ini dapat dilihat pada file",font=teks2,bg="white"))
    tkgrid(tklabel(jendela11,text="   (PDF) yang dapat diunduh pada link di bawah ini:",font=teks2,bg="white"))
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
    
    openlink<-function()
    {
      browseURL("https://drive.google.com/file/d/1qUAv0d8zWFDcPITqsCtU4E0SBp39DOCh/view?usp=drivesdk ")
    }
    
    tt<-tkbutton(jendela11,text="OPEN LINK",font=teks3,fg="white",bg="#d2daff",command=openlink)
    tkgrid(tt)
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
    tt2<-tkbutton(jendela11,text="KEMBALI",font=teks3,fg="white",bg="#d2daff",command=function()tkdestroy(jendela11))
    tkgrid(tt2)
    tkgrid(tklabel(jendela11,text=" ",bg="white"))
  }  
  
  
  tkadd(topmenu,"cascade",label="HELP",menu=menu3)
  tkadd(menu3,"command",label="Cara Input dan Import Data",command=carainputimpor)
  tkadd(menu3,"command",label="Panduan Pengguna",command=userguide)
  tkadd(menu3,"command",label="Materi",command=materi)
  tkadd(menu3,"command",label="Contoh Soal",command=consol)
  
}
tombolmenu=tkbutton(frame4,text="MENU UTAMA",font=teks3,bg="#c5c3c6",command=menu)
tkpack(tombolmenu,padx=12,pady=12,side="bottom")
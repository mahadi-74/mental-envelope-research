# Step 1: Run with FALSE. Review Results before changing to TRUE.
RUN_ANALYSIS <- FALSE
INCLUDE_UNDER18 <- FALSE # change only after supervisor confirms consent
packages <- c('readxl','openxlsx')
for (p in packages) if (!requireNamespace(p, quietly=TRUE)) install.packages(p, repos='https://cloud.r-project.org')
file <- 'Mental_Envelope_Excel.xlsx'
if (!file.exists(file)) stop('Set working directory to the folder containing the workbook.')
dir.create('Results',showWarnings=FALSE)
read <- function(s) as.data.frame(readxl::read_excel(file,sheet=s,col_types='text',trim_ws=FALSE,.name_repair='minimal'))
map <- read('Heading_map'); key <- read('Codebook'); opts <- read('Multi_options')
# The codebook uses the exact original answers. Do not replace missing with 0.
norm <- function(x) {
 x <- tolower(trimws(x)); x <- gsub('[[:space:]]+',' ',x)
 x <- gsub('\u2013','-',x,fixed=TRUE); x <- gsub('\u2014','-',x,fixed=TRUE)
 gsub('\u2265','>=',x,fixed=TRUE)
}
cleanmulti <- function(x) {
 if(is.na(x)||!nzchar(trimws(x))) return(character())
 x <- norm(x); x <- gsub('hawkers, parking','hawkers; parking',x,fixed=TRUE)
 z <- trimws(strsplit(x,',',fixed=TRUE)[[1]])
 z <- gsub(';',',',z,fixed=TRUE)
 a <- c('con-struction/materials'='construction/materials','by-standers intervened'='bystanders intervened', 'others'='other','no last-ing effect'='no lasting effect','avoided/changed the footpath or routen'='avoided/changed the footpath or route')
 j <- match(z,names(a)); z[!is.na(j)] <- unname(a[j[!is.na(j)]])
 unique(z[nzchar(z)])
}
issues <- data.frame(Group=character(),ID=character(),Variable=character(),Issue=character())
flag <- function(d,g,v,where,msg) {
 ix <- which(!is.na(where)&where)
 if(length(ix)) issues <<- rbind(issues,data.frame(Group=g,ID=d$ID[ix],Variable=v,Issue=msg))
}
code_group <- function(g,sheet) {
 d <- read(sheet); h <- map[map$Group==g,]; h <- h[order(as.integer(h$Column)),]
 if(!identical(norm(names(d)),norm(h[['Original heading']]))) stop(paste('Original headings changed:',sheet))
 names(d) <- h[['Short name']]; d$ID <- sprintf('%s%03d',g,seq_len(nrow(d)))
 for(v in h[['Short name']][h$Type=='single']) {
  k <- key[key$Variable==v,]; j <- match(d[[v]],k[['Answer as stored']]);
  flag(d,g,v,!is.na(d[[v]])&is.na(j),'Unexpected answer; check dictionary')
  d[[paste0(v,'_c')]] <- as.numeric(k$Code[j])
 }
 for(v in h[['Short name']][h$Type=='multiple']) {
  o <- opts[opts$Variable==v,]; z <- lapply(d[[v]],cleanmulti)
  good <- vapply(z,function(x) length(x)>0 && all(x %in% o[['Option label']]),logical(1))
  if(v %in% c('p8','m20')) good <- good & !vapply(z,function(x) 'none' %in% x && length(x)>1,logical(1))
  flag(d,g,v,!good & !is.na(d[[v]]),'Invalid or unknown multiple answer')
  for(j in seq_len(nrow(o))) d[[o[['Option ID']][j]]] <- ifelse(good,as.integer(vapply(z,function(x) o[['Option label']][j] %in% x,logical(1))),NA_integer_)
  d[[paste0(v,'_n')]] <- ifelse(good,lengths(z),NA_integer_)
 }
 age <- if(g=='P') d$p1_c else d$m1_c
 d$eligible <- !is.na(age) & (age>1 | INCLUDE_UNDER18)
 flag(d,g,'age',!d$eligible,'Check age and consent; excluded from analysis by default')
 if(g=='P') {
  d$recent <- ifelse(is.na(d$p4_c),NA,d$p4_c>0)
  d$argument <- ifelse(is.na(d$p24_c),NA,d$p24_c>0)
  d$priority_ok <- !is.na(d$p27_n)&d$p27_n<=3
  flag(d,g,'p14',!is.na(d$p14_unverified),'Duplicate P13 heading; do not use as P14 without confirmation')
  flag(d,g,'p19',d$recent==FALSE & !is.na(d$p19_c),'May be older encounter; exclude from main encounter model')
  flag(d,g,'p25',d$argument==FALSE & !is.na(d$p25),'Argument follow-up not eligible')
 } else {
  d$recent <- ifelse(is.na(d$m5_c),NA,d$m5_c>0)
  d$argument <- ifelse(is.na(d$m27_c),NA,d$m27_c>0)
  d$priority_ok <- !is.na(d$m30_n)&d$m30_n<=3
  flag(d,g,'m_em_unverified',!is.na(d$m_em_unverified),'Unclear extra emotion; exclude')
  flag(d,g,'m7',d$recent==FALSE & !is.na(d$m7_c),'May be older use; exclude from main encounter model')
  flag(d,g,'m28',d$argument==FALSE & !is.na(d$m28),'Argument follow-up not eligible')
  flag(d,g,'m6',d$recent==TRUE & d$m6_c==0,'Recent riding but reason says never used; check')
 }
 flag(d,g,'priority',!d$priority_ok & !is.na(if(g=='P') d$p27_n else d$m30_n),'More than 3 choices; exclude from main priority table')
 d
}
P <- code_group('P','Pedestrian_raw'); M <- code_group('M','Rider_raw')
stopifnot(nrow(P)==250,nrow(M)==150)
# Write plain, centered Excel output. No cell background color.
wb <- openxlsx::createWorkbook()
center <- openxlsx::createStyle(halign='center',valign='center',wrapText=TRUE)
for(nm in c('Pedestrians','Riders','Checks')) {
 x <- switch(nm,Pedestrians=P,Riders=M,Checks=issues)
 openxlsx::addWorksheet(wb,nm)
 openxlsx::writeData(wb,nm,x)
 openxlsx::addStyle(wb,nm,center,rows=seq_len(nrow(x)+1),
                    cols=seq_len(ncol(x)),gridExpand=TRUE,stack=TRUE)
 openxlsx::freezePane(wb,nm,firstRow=TRUE)
 openxlsx::setColWidths(wb,nm,cols=seq_len(ncol(x)),widths=22)
}
openxlsx::saveWorkbook(wb,'Results/All_answers_and_codes.xlsx',overwrite=TRUE)
write.csv(issues,'Results/Data_checks.csv',row.names=FALSE)
if(!RUN_ANALYSIS) {
 message('Coding complete. Send All_answers_and_codes.xlsx and Data_checks.csv to the supervisor. Analysis not run.')
} else {
 # Analysis uses eligible records only; keep group denominators separate.
 P <- P[P$eligible,]; M <- M[M$eligible,]
 Pr <- P[which(P$recent),]; Mr <- M[which(M$recent),]
 Pa <- P[which(P$argument),]; Ma <- M[which(M$argument),]
 savecsv <- function(x,n) write.csv(x,file.path('Results',paste0(n,'.csv')),row.names=FALSE,na='')
 freq <- function(d,v) {
  z <- d[[v]]; t <- table(z,useNA='no'); n <- sum(!is.na(z))
  if(!n) return(data.frame(Variable=v,Code=NA,Count=0,Valid=0,Missing=length(z),Percent=NA))
  data.frame(Variable=v,Code=names(t),Count=as.integer(t),Valid=n,Missing=sum(is.na(z)),Percent=100*as.integer(t)/n)
 }
 manyfreq <- function(d,vs) do.call(rbind,lapply(vs,function(v) freq(d,v)))
 savecsv(data.frame(Group=c('P','M'),All=c(250,150),Eligible=c(nrow(P),nrow(M)),Recent=c(nrow(Pr),nrow(Mr)),Argument=c(nrow(Pa),nrow(Ma))),'01_sample')
 savecsv(manyfreq(P,c('p1_c','p2_c','p3_c','p4_c','p5_c','p6_c','p7_c','p9_c','p10_c','p11_c')),'02_pedestrian_profile')
 savecsv(manyfreq(M,c('m1_c','m2_c','m3_c','m4_c','m5_c','m18_c','m19_c','m21_c','m22_c','m23_c')),'03_rider_profile')
 savecsv(manyfreq(P,c('p12_c','p13_c','p15_c','p16_c','p17_c','p18_c','p21_c','p22_direction_c','p23_noise_c','p28_c','p29_c')),'04_pedestrian_attitudes')
 savecsv(manyfreq(M,c(paste0('m',9:17,'_c'),'m31_c','m32_c')),'05_rider_attitudes')
 savecsv(manyfreq(Pr,c('p19_c','p20_c','p_em_anxiety_c','p_em_fear_c','p_em_irritation_c','p_em_startle_c','p_em_trapped_c','p_em_anger_c')),'06_pedestrian_encounter')
 savecsv(manyfreq(Mr,c('m6_c','m7_c','m8_c','m_em_guilt_c','m_em_anxiety_c','m_em_embarrassment_c','m_em_irritation_c','m_em_anger_c')),'07_rider_experience')
 # Compare only closely corresponding attitudes; groups are independent.
 pairs <- data.frame(P=c('p15_c','p16_c','p17_c','p29_c'),M=c('m12_c','m11_c','m14_c','m31_c'),Topic=c('Low-speed discomfort','Rider should wait','Offense unacceptable','Exclusive walking space'))
 compare <- function(a,b,topic) {
  a <- a[!is.na(a)]; b <- b[!is.na(b)]; na <- length(a); nb <- length(b)
  if(!na || !nb) return(data.frame(Topic=topic,P_n=na,M_n=nb,P_agree=NA,M_agree=NA,Diff_pp=NA,Low=NA,High=NA,p=NA))
  x <- sum(a>=4); y <- sum(b>=4)
  # Fisher exact test and conservative Wilson/Newcombe-style interval for difference
  ci <- function(k,n) { z<-qnorm(.975); p<-k/n; c((p+z*z/(2*n)-z*sqrt(p*(1-p)/n+z*z/(4*n*n)))/(1+z*z/n),(p+z*z/(2*n)+z*sqrt(p*(1-p)/n+z*z/(4*n*n)))/(1+z*z/n)) }
  ca<-ci(x,na); cb<-ci(y,nb)
  data.frame(Topic=topic,P_n=na,M_n=nb,P_agree=100*x/na,M_agree=100*y/nb,Diff_pp=100*(x/na-y/nb),Low=100*(ca[1]-cb[2]),High=100*(ca[2]-cb[1]),p=fisher.test(matrix(c(x,na-x,y,nb-y),nrow=2))$p.value)
 }
 cmp <- do.call(rbind,lapply(seq_len(nrow(pairs)),function(i) compare(P[[pairs$P[i]]],M[[pairs$M[i]]],pairs$Topic[i])))
 cmp$p_BH <- p.adjust(cmp$p,'BH'); savecsv(cmp,'08_attitude_comparison')
 png('Results/Figure_attitudes.png',width=1000,height=650,res=120); par(mar=c(10,5,2,1));barplot(t(as.matrix(cmp[,c('P_agree','M_agree')])),beside=TRUE,names.arg=cmp$Topic,las=2,ylim=c(0,110),col=c('grey35','grey80'),ylab='Agree or strongly agree (%)');legend('topright',c('Pedestrian','Rider'),fill=c('grey35','grey80'),bty='n');dev.off()
 # Multiple choice: denominator is people with a valid response to the question.
 multi <- function(d,v) {
  o <- opts[opts$Variable==v,]; do.call(rbind,lapply(seq_len(nrow(o)),function(j){ x<-d[[o[['Option ID']][j]]]; n<-sum(!is.na(x)); data.frame(Variable=v,Option=o[['Option label']][j],Count=sum(x==1,na.rm=TRUE),Valid=n,Percent=if(n) 100*sum(x==1,na.rm=TRUE)/n else NA)}))
 }
 savecsv(rbind(multi(P,'p8'),multi(M,'m20'),multi(Pr,'p23_reaction'),multi(Mr,'m26'),multi(Pa,'p25'),multi(Pa,'p26'),multi(Ma,'m28'),multi(Ma,'m29')),'09_reactions_obstacles_arguments')
 savecsv(rbind(freq(P,'p24_c'),freq(M,'m27_c')),'10_argument_frequency')
 savecsv(rbind(multi(P[which(P$priority_ok),],'p27'),multi(M[which(M$priority_ok),],'m30')),'11_priority_main')
 savecsv(rbind(multi(P,'p27'),multi(M,'m30')),'12_priority_all_answers_sensitivity')
 # Objective 1: recalled geometry and fear. Recent subgroup only.
 # Binary grouping is for analysis, NOT a design standard or estimated ME boundary.
 Pr$close <- ifelse(is.na(Pr$p20_c),NA,as.integer(Pr$p20_c==1))
 Pr$faster <- ifelse(is.na(Pr$p19_c),NA,as.integer(Pr$p19_c>=3))
 Pr$high_fear <- ifelse(is.na(Pr$p_em_fear_c),NA,as.integer(Pr$p_em_fear_c>=3))
 Pr$narrow <- ifelse(is.na(Pr$p7_c),NA,as.integer(Pr$p7_c==1))
 Mr$close <- ifelse(is.na(Mr$m8_c),NA,as.integer(Mr$m8_c==1))
 # Tables use original ordered categories and all five fear levels.
 cross <- function(d,x,y,n){ z<-table(d[[x]],d[[y]]); tab <- as.data.frame.matrix(z); tab <- data.frame(Category=rownames(tab),tab,check.names=FALSE); savecsv(tab,n); invisible(z) }
 cross(Pr,'p20_c','p_em_fear_c','13_clearance_fear')
 cross(Pr,'p19_c','p_em_fear_c','14_speed_fear')
 cross(Pr,'p7_c','p23_reaction_4','15_width_step_onto_road')
 z <- cross(Pr,'close','high_fear','16_close_high_fear')
 if(all(dim(z)==c(2,2))) writeLines(capture.output(fisher.test(z)), 'Results/16_clearance_fear_test.txt')
 # Use odds ratios and Wald CI only if stable. Save warnings and checks.
 fit_binary <- function(d,f,n) {
  old <- file.path('Results',paste0(n,'.csv')); if(file.exists(old)) file.remove(old)
  x <- model.frame(f,d,na.action=na.omit); y <- model.response(x)
  k<-ncol(model.matrix(f,x))-1; nn<-nrow(x)
  log<-c(paste('Complete rows',nn),paste('Events',sum(y==1)),paste('Non-events',sum(y==0)),paste('Predictor parameters',k))
  if(nn==0 || min(sum(y==1),sum(y==0))<10*max(k,1) || any(vapply(x[-1],function(z) length(unique(z))<2,logical(1)))) {writeLines(c(log,'Model skipped: sparse outcome or predictor. Report tables instead.'),paste0('Results/',n,'_check.txt'));return(invisible(NULL))}
  warnings<-character(); m<-tryCatch(withCallingHandlers(glm(f,data=x,family=binomial()),warning=function(w){warnings<<-c(warnings,conditionMessage(w));invokeRestart('muffleWarning')}),error=function(e)e)
  if(inherits(m,'error')) {writeLines(c(log,conditionMessage(m)),paste0('Results/',n,'_check.txt'));return(invisible(NULL))}
  b<-coef(summary(m)); stable<-m$converged && all(is.finite(b)) && all(abs(b[,1])<15) && all(b[,2]<5) && !length(warnings)
  writeLines(c(log,paste('Converged',m$converged),paste('Stable check',stable),warnings,capture.output(summary(m))),paste0('Results/',n,'_check.txt'))
  if(!stable) return(invisible(NULL))
  savecsv(data.frame(Term=rownames(b),OR=exp(b[,1]),Low=exp(b[,1]-1.96*b[,2]),High=exp(b[,1]+1.96*b[,2]),p=b[,4]),n)
 }
 # Main model: close clearance; speed is very sparse, so show speed table first.
 fit_binary(Pr,high_fear~close,'17_fear_model')
 fit_binary(Pr,high_fear~close+faster,'18_fear_speed_sensitivity')
 # Objective 2: forced onto road and rider behavior (reported, not matched encounters).
 fit_binary(Pr,p23_reaction_4~narrow,'19_width_reaction_exploratory')
 M$recent01 <- as.integer(M$recent)
 M$offense_agree <- ifelse(is.na(M$m14_c),NA,as.integer(M$m14_c>=4))
 M$frequent_riding <- ifelse(is.na(M$m3_c),NA,as.integer(M$m3_c>=3))
 cross(M,'m14_c','recent01','20_offense_recent_riding')
 fit_binary(M,recent01~offense_agree+frequent_riding,'21_rider_use_model')
 # Compare selected reactions by clearance, not a causal or paired comparison.
 cross(Mr,'close','m26_4','22_close_horn')
 cross(Pr,'close','p23_reaction_2','23_close_move_aside')
 cross(P,'p7_c','p28_c','24_width_barrier_support')
 cross(M,'recent01','m32_c','25_riding_barrier_support')
 # Sensitivity: include plausible older encounters, but not as a recent-event estimate.
 cross(P,'p20_c','p_em_fear_c','26_all_known_clearance_fear')
 cross(Pr,'p20_c','p_em_trapped_c','27_clearance_trapped')
 cross(Pr,'p20_c','p_em_anxiety_c','28_clearance_anxiety')
 writeLines(capture.output(sessionInfo()),'Results/session_info.txt')
 message('Analysis complete. Open Results. Check all model check files before using any result.')
}

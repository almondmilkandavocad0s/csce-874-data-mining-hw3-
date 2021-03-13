## Collect arguments
args <- commandArgs(TRUE)

## Default setting when no arguments passed
if(length(args) < 1) {
  args <- c("--help")
}

## Help section
if("--help" %in% args) {
  cat("
      The k means implementation
 
      Arguments:
      --data=data.csv   - csv file with m instances (row) and n attributes (column) 
      --k=k1            - k clusters
      --e=ssdchange     - stop when the change of ssd is below e
      --i=iteration     - stop at i iterations
      --help            - print this text
 
      Example:
      Rscript ./a3.R --data=data.csv --k=3 [options: --i=10 --d=100] \n\n")
  
  q(save="no")
}

## Parse arguments (we expect the form --arg=value)
parseArgs <- function(x) strsplit(sub("^--", "", x), "=")
argsDF <- as.data.frame(do.call("rbind", parseArgs(args)))
argsL <- as.list(as.character(argsDF$V2))
names(argsL) <- argsDF$V1

if(is.null(argsL$data)) {
  cat('Input data missed. Use --help')
  q(save="no")
}

if(is.null(argsL$k)) {
  cat('Cluster number missed. Use --help')
  q(save="no")
} else {k=as.numeric(argsL$k)}

if(!is.null(argsL$e) & !is.null(argsL$i)) {
  cat("--d and --i cannot be used at the same time.")
  q(save="no")
}

## epsilon default
if(is.null(argsL$e)) {
  argsL$e=0
} else {argsL$e=as.numeric(argsL$e)}

## iteration default
if(is.null(argsL$i)) {
  argsL$i=Inf
} else {argsL$i=as.numeric(argsL$i)}


library(tidyverse)
library(dplyr) #need dplyr version 1.0.3 and above

ssd=function(data,k,ctrs){
  for(i in 1:k){
    sq=sweep(data,MARGIN = 2,STATS = as.numeric(ctrs[i,]),FUN = "-")^2
    d[,i] = rowSums(sq)
  }
  return(d)
}

grp.data=function(data,d){
  grpdata=data %>% mutate(grp=unlist(apply(d, 1,which.min)))
  return(grpdata)
}

new.ctr=function(grpdata){
  ctrs = grpdata %>% group_by(grp) %>% summarise(across(everything(), list(mean)))
  ctrs$grp = NULL
  return(ctrs)
}

t.start = proc.time()
data=read.csv(argsL$data)
#initiate centers randomly
#seed
ctr.init=sample(c(1:nrow(data)),k,replace = F)
ctrs=data[ctr.init,]

x=0 # iteration number
d=matrix(Inf,nrow(data),k) # ensure that the d.change will be Inf at first iteration

statement=TRUE

# stops when any part of statement does not meet
while (statement){
  ctrs.old=ctrs
  d.old=d
  d=ssd(data,k,ctrs)
  grpdata=grp.data(data,d)
  ctrs=new.ctr(grpdata)
  d.change=abs(sum(d.old-d)) # change of ssd
  x=x+1
  statement=x<argsL$i & d.change>argsL$e
}
t.proc=(proc.time()-t.start)[3]

prefix=unlist(strsplit(argsL$data, "[.]"))[1]
write.table(ctrs,paste0(prefix,".ctr.csv"),quote = F)
write.table(grpdata,paste0(prefix,".grp.csv"),row.names = F,quote = F)
cat("Kmeans finished after", x, "iterations in",t.proc,"seconds\n")

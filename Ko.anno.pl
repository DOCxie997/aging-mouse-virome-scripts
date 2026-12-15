#!/usr/bin/perl -w
use strict;
use warnings;
use FindBin qw/$Bin/;
die "usage: perl $0 kobas.anno.list outDir\n" unless(@ARGV == 2);
my ($list,$outDir) = @ARGV;
$outDir =~ s/\/$//;
`mkdir $outDir` unless(-e $outDir);
my (%mess,%Kdes,%K2ko,%level);
open INK,"$Bin/../data/KEGG.K2ko.txt" or die "$!\n";
while(<INK>){
chomp;
next if(/^#/);
my @temp = split /\t/;
$Kdes{$temp[0]} = $temp[2];
$K2ko{$temp[0]} = $temp[1];
}
close INK;
open INL,"$Bin/../data/ko-3level.txt" or die "$!\n";
while(<INL>){
chomp;
next if(/^#/);
my @temp = split /\t/;
$level{$temp[0]} = "$temp[1]\t$temp[2]\t$temp[3]";
}
close INL;
open IN,$list or die "$!\n";
open OUKA,"> $outDir/kegg.anno.txt" or die "$!\n";
open OUT,"> $outDir/kegg.category.xls" or die "$!\n";
print OUT "Gene\tOrthology\tPathway-level1\tPathway-level2\tPathway-level3\tPathway\tDescription\n";
open OUE,"> $outDir/kegg.noPathway.xls" or die "$!\n";
while(my $file = <IN>){
chomp $file;
open INF,$file or die "$!\n";
while(<INF>){
chomp;
next if(/^#/);
last if(/^\/\/\//);
my @temp = split /\t/;
next if(@temp < 2);
if($temp[1] =~ /^(K\d{5,5})\|/){
my $K = $1;
if(exists $K2ko{$K}){
my @koList  = split /\;/,$K2ko{$K};
foreach my $ko(@koList){
my $koName = (split /\:/,$ko)[-1];
if(exists $level{$koName}){
print OUT "$temp[0]\t$K\t$level{$koName}\t$ko\t$Kdes{$K}\n";
}else{
print OUE "$temp[0]\t$temp[1]\t$ko:no-pathway-level\n";
}
}
}else{
print OUE "$temp[0]\t$temp[1]\t$K:not-in-pathway-KO\n";
}
}else{
die "error $_\n" if($temp[1] !~ /None/i);
}
print OUKA "$_\n";
}
close INF;
}
close IN;close OUKA;close OUT;close OUE;

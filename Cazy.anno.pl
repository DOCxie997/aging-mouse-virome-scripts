#!/usr/bin/perl -w
use strict;
use warnings;
die "usage: perl $0 cazy.out.ps FamInfo.txt prefix\n" unless(@ARGV == 3);
my ($input,$des,$prefix) = @ARGV;
my (%mess,%used);
open IND,$des or die "$!\n";
while(<IND>){
chomp;
my @temp = split /\t/;
$mess{$temp[0]} = $_;
}
close IND;
open IN,$input or die "$!\n";
open OUT,"> $prefix.align.txt" or die "$!\n";
print OUT "#Query\tQ-Length\tSubject\tS-Subject\tQ-start\tQ-end\tS-start\tS-end\tEvalue\tCoverage\n";
open OUTN,"> $prefix.anno.txt" or die "$!\n";
print OUTN "#geneID\tCAZy-family\tmodels-based-upon\tCAZy-class\tCAZy-note\tCAZy-activities\n";
while(<IN>){
chomp;
next if(/^#/);
my @temp = split /\t/;
next unless($temp[4] < 1e-15 and $temp[9] > 0.35);
$temp[0] = $1 if($temp[0] =~ /(\S+)\.hmm/);
print OUT "$temp[2]\t$temp[3]\t$temp[0]\t$temp[1]\t$temp[7]\t$temp[8]\t$temp[5]\t$temp[6]\t$temp[4]\t$temp[9]\n";
next if(exists $used{$temp[2]}{$temp[0]});
$used{$temp[2]}{$temp[0]}++;
if(exists $mess{$temp[0]}){
print OUTN "$temp[2]\t$mess{$temp[0]}\n";
}else{
my $class = $1 if($temp[0] =~ /(\D+)/);
$class = "NA" unless($class);
print OUTN "$temp[2]\t$temp[0]\tNA\t$class\tNA\tNA\n";
}
}
close IN;
close OUT;
close OUTN;

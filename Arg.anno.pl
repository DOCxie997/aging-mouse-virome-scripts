#!/usr/bin/perl -w
use strict;
use warnings;
die "usage: perl $0 blastp.m8.txt arg.anno.txt identity.cutoff output\n" unless(@ARGV == 4);
my ($blast,$anno,$identity,$output) = @ARGV;
my (%rank,%mech,%type,%subtype);
open INA,$anno or die "$!\n";
while(<INA>){
chomp;
next if(/^#/);
my @temp = split /\t/;
$rank{$temp[0]} = $temp[1];
$type{$temp[0]} = $temp[2];
$subtype{$temp[0]} = $temp[3];
$mech{$temp[0]} = $temp[5];
}
close INA;
my %used;
open INB,$blast or die "$!\n";
open OUT,"> $output" or die "$!\n";
print OUT "#Gene\tRank\tType\tSubtype\tMechanism\n";
while(<INB>){
chomp;
my @temp = split;
next if(exists $used{$temp[0]});
$used{$temp[0]}++;
next if($temp[2] < $identity);
die "error: $_\n" unless(exists $type{$temp[1]} and exists $subtype{$temp[1]});
print OUT "$temp[0]\t$rank{$temp[1]}\t$type{$temp[1]}\t$subtype{$temp[1]}\t$mech{$temp[1]}\n";
}
close INB;
close OUT;

#!/usr/bin/perl -w
use strict;
use warnings;
use FindBin qw/$Bin/;
die "usage: perl $0 blast.M8.txt VFDB.anno.txt identity.cutoff output\n" unless(@ARGV == 4);
my ($input,$annoFile,$cutoff,$output) = @ARGV;
my %mess;
open INA,"$annoFile" or die "$!\n";
while(<INA>){
chomp;
next if(/^#/);
my @temp = split /\t/;
my $query = shift @temp;
$mess{$query} = join "\t",@temp;
}
close INA;
my %used;
open IN,$input or die "$!\n";
open OUT,"> $output" or die "$!\n";
print OUT "#Query\tType\tVFID\tVF_Name\tTaxonomy\tVFCID\tVFcategory\tFunction\n";
while(<IN>){
chomp;
my @temp = split /\t/;
next unless($temp[2] >= $cutoff);
next if(exists $used{$temp[0]});
$used{$temp[0]}++;
die "error: reference has no message: $temp[1]\n" unless(exists $mess{$temp[1]});
print OUT "$temp[0]\t$mess{$temp[1]}\n";
}
close IN;
close OUT;

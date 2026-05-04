use common::sense;
require Encode::Locale;
use Encode;
use strict;
use warnings;

my %count;
my $file = shift or die "Usage: $0 FILE\n";
my $output_filename = './word-list.txt';  # Выходной файл

open my $fh, '<:encoding(UTF-8)', $file or die "Could not open '$file': $!";
while (my $line = <$fh>) {
    chomp $line;
    foreach my $str (split /\s+/, $line) {
        $count{$str}++;
    }
}
close($fh);

# Открываем выходной файл для записи
open my $fh_out, '>:encoding(UTF-8)', $output_filename or die "Could not open '$output_filename': $!";

# Выводим результаты в файл
foreach my $str (sort keys %count) {
    printf $fh_out "%-31s %s\n", $str, $count{$str};
}

close($fh_out);

print "Готово! Результаты сохранены в $output_filename\n";

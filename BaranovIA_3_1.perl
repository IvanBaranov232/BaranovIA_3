use common::sense;
require Encode::Locale;
use Encode;

my @lettersRU = qw(А Б В И Н О Р а б в и н о р);
my %chCount;

my $input_filename = './hlpl-data.txt';
my $output_filename = './BaranovIA_3_1.txt';

# Читаем файл построчно
open(my $fh_in, '<:encoding(UTF-8)', $input_filename) or die "Не могу открыть файл $input_filename: $!";
while (my $line = <$fh_in>) {
    # Считаем символы в каждой строке
    ++$chCount{$_} for split '', $line;
}
close($fh_in);

# Записываем результаты
open(my $fh_out, '>:encoding(UTF-8)', $output_filename) or die "Не могу открыть файл $output_filename: $!";

for (@lettersRU) {
    print $fh_out "$_ = $chCount{$_}\n" if $chCount{$_} > 0;
}

close($fh_out);

print "Готово! Результаты в файле $output_filename\n";

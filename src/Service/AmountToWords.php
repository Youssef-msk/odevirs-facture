<?php

namespace App\Service;

/**
 * Convertit un montant en toutes lettres (français), ex. :
 * 1280.50 => "mille deux cent quatre-vingts dirhams et cinquante centimes".
 */
class AmountToWords
{
    private const UNITS = [
        '', 'un', 'deux', 'trois', 'quatre', 'cinq', 'six', 'sept', 'huit', 'neuf', 'dix',
        'onze', 'douze', 'treize', 'quatorze', 'quinze', 'seize',
    ];

    private const TENS = [
        2 => 'vingt', 3 => 'trente', 4 => 'quarante', 5 => 'cinquante',
        6 => 'soixante', 7 => 'soixante', 8 => 'quatre-vingt', 9 => 'quatre-vingt',
    ];

    public function convert(float $amount, string $currency = 'dirhams', string $cents = 'centimes'): string
    {
        $amount = round(abs($amount), 2);
        $integer = (int) floor($amount);
        $decimal = (int) round(($amount - $integer) * 100);

        $text = $this->numberToWords($integer)
            // "un million de dirhams", "deux milliards de dirhams"
            .(($integer > 0 && $integer % 1_000_000 === 0) ? ' de ' : ' ')
            .($integer < 2 ? rtrim($currency, 's') : $currency);
        if ($decimal > 0) {
            $text .= ' et '.$this->numberToWords($decimal).' '.($decimal < 2 ? rtrim($cents, 's') : $cents);
        }

        return $text;
    }

    public function numberToWords(int $number): string
    {
        if ($number === 0) {
            return 'zéro';
        }

        $parts = [];

        $billions = intdiv($number, 1_000_000_000);
        $number %= 1_000_000_000;
        if ($billions > 0) {
            $parts[] = $this->numberToWords($billions).($billions > 1 ? ' milliards' : ' milliard');
        }

        $millions = intdiv($number, 1_000_000);
        $number %= 1_000_000;
        if ($millions > 0) {
            $parts[] = $this->belowThousand($millions, true).($millions > 1 ? ' millions' : ' million');
        }

        $thousands = intdiv($number, 1000);
        $number %= 1000;
        if ($thousands > 0) {
            // "mille" est invariable, et "cent"/"quatre-vingt" ne prennent pas de "s" devant lui.
            $parts[] = $thousands === 1 ? 'mille' : $this->belowThousand($thousands, false).' mille';
        }

        if ($number > 0) {
            $parts[] = $this->belowThousand($number, true);
        }

        return implode(' ', $parts);
    }

    private function belowThousand(int $number, bool $final): string
    {
        $hundreds = intdiv($number, 100);
        $rest = $number % 100;

        if ($hundreds === 0) {
            return $this->belowHundred($rest, $final);
        }

        $text = $hundreds === 1 ? 'cent' : self::UNITS[$hundreds].' cent';
        if ($rest === 0) {
            return ($hundreds > 1 && $final) ? $text.'s' : $text;
        }

        return $text.' '.$this->belowHundred($rest, $final);
    }

    private function belowHundred(int $number, bool $final): string
    {
        if ($number <= 16) {
            return self::UNITS[$number];
        }
        if ($number < 20) {
            return 'dix-'.self::UNITS[$number - 10];
        }

        $ten = intdiv($number, 10);
        $unit = $number % 10;

        // 70-79 et 90-99 : soixante-dix..., quatre-vingt-dix...
        if ($ten === 7 || $ten === 9) {
            $separator = ($ten === 7 && $unit === 1) ? ' et ' : '-';

            return self::TENS[$ten].$separator.$this->belowHundred(10 + $unit, $final);
        }

        if ($unit === 0) {
            return ($ten === 8 && $final) ? 'quatre-vingts' : self::TENS[$ten];
        }
        if ($unit === 1 && $ten !== 8) {
            return self::TENS[$ten].' et un';
        }

        return self::TENS[$ten].'-'.self::UNITS[$unit];
    }
}

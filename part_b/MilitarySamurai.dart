import 'Samurai.dart';

class MilitarySamurai extends Samurai {
  MilitarySamurai.recruit(super.name) : super.recruit();

  @override
  samuraiType getType() => samuraiType.military;

  // A2 - attack = hitPower + 10.0
  @override
  double attack() {
    print('${getName()} shouts: For the Shogun! Haaaaiiii!');
    return getHitPower()! + 10.0;
  }

  // B1 - critical hit: damage x 1.5 to 2.0
  @override
  double criticalHit(double incomingDamage) {
    double multiplier = 1.5 + dice.nextDouble() * (2.0 - 1.5);
    return incomingDamage * multiplier;
  }

  // B1 - agility: 5% chance to avoid the attack
  // (less than the ronin, because of the heavy armor)
  @override
  bool agility() {
    int agilityPercentage = dice.nextInt(100) + 1; // 1-100
    return agilityPercentage <= 5;
  }
}

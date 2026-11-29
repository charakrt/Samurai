import 'Samurai.dart';

class Ronin extends Samurai {
  Ronin.recruit(super.name) : super.recruit();

  @override
  samuraiType getType() => samuraiType.ronin;

  // A2 - attack = hitPower + 5.0 + hitPower / 4.0
  @override
  double attack() {
    print('${getName()} shouts: My blade speaks for me! Haaaaiiii!');
    return getHitPower()! + 5.0 + (getHitPower()! / 4.0);
  }

  // B1 - critical hit: damage x 1.5 to 2.5
  @override
  double criticalHit(double incomingDamage) {
    double multiplier = 1.5 + dice.nextDouble() * (2.5 - 1.5);
    return incomingDamage * multiplier;
  }

  // B1 - agility: 15% chance to avoid the attack
  @override
  bool agility() {
    int agilityPercentage = dice.nextInt(100) + 1; // 1-100
    return agilityPercentage <= 15;
  }
}

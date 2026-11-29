import 'Samurai.dart';

// battle logic: who hits whom and how hard
class Tool {
  // randomness changes only how strong an attack is,
  // not the rules of the weapons, the defense or the life:
  // - full attack: (attack + weapon) x 0.90 to 1.10
  // - weak attack: (attack + weapon) x 0.50 to 0.80
  static const double fullMin = 0.90;
  static const double fullMax = 1.10;
  static const double weakMin = 0.50;
  static const double weakMax = 0.80;

  // below this life a samurai can only make weak attacks
  static const double woundedLife = 30.0;

  static void attack(Samurai striker, Samurai defender, {bool weak = false}) {
    print('\n${striker.getName()} → ${defender.getName()}');

    // a dead samurai cannot attack or be attacked
    if (!striker.isAlive()) {
      print('${striker.getName()} has fallen and cannot fight anymore.');
      return;
    }
    if (!defender.isAlive()) {
      print('${defender.getName()} has already fallen.');
      return;
    }

    double basicAttack = striker.attack();
    double weaponPower = striker.getWeaponPower();

    double factor = weak
        ? weakMin + dice.nextDouble() * (weakMax - weakMin)
        : fullMin + dice.nextDouble() * (fullMax - fullMin);

    double incomingDamage = (basicAttack + weaponPower) * factor;
    double damage = defender.defend(incomingDamage);

    double lifeBefore = defender.getLife()!;
    defender.setLife(lifeBefore - damage);

    String kind = weak ? 'Weak attack' : 'Full attack';
    print(
      '$kind: ${basicAttack.toStringAsFixed(2)} | Weapon: ${weaponPower.toStringAsFixed(2)} | Random factor: ${factor.toStringAsFixed(2)}',
    );
    print(
      '${defender.getName()}\'s defense reduction: ${defender.getProtection().toStringAsFixed(1)}',
    );
    print(
      '${defender.getName()}\'s life: ${lifeBefore.toStringAsFixed(2)} → ${defender.getLife()!.toStringAsFixed(2)}',
    );
  }

  // checkState() and printState() for every samurai in a step
  static void report(List<Samurai> involved) {
    print('\nInvolved warriors:');
    for (Samurai samurai in involved) {
      samurai.checkState();
      samurai.printState();
    }
  }

  static List<Samurai> alive(List<Samurai> team) {
    return team.where((samurai) => samurai.isAlive()).toList();
  }

  static bool isTeamDefeated(List<Samurai> team) {
    return alive(team).isEmpty;
  }
}

import '../models/achievement.dart';

class Achievements {
  static List<Achievement> getAllAchievements() {
    return [
      Achievement(
        id: 'first_question',
        nameEn: 'First Steps',
        nameTr: 'İlk Adımlar',
        descriptionEn: 'Answer your first question',
        descriptionTr: 'İlk soruyu cevapla',
        emoji: '🎯',
        requiredQuestions: 1,
        type: AchievementType.questions,
      ),
      Achievement(
        id: 'level_5',
        nameEn: 'Rising Star',
        nameTr: 'Yükselen Yıldız',
        descriptionEn: 'Reach level 5',
        descriptionTr: '5. seviyeye ulaş',
        emoji: '⭐',
        requiredLevel: 5,
        type: AchievementType.level,
      ),
      Achievement(
        id: 'level_10',
        nameEn: 'Expert',
        nameTr: 'Uzman',
        descriptionEn: 'Reach level 10',
        descriptionTr: '10. seviyeye ulaş',
        emoji: '🏆',
        requiredLevel: 10,
        type: AchievementType.level,
      ),
      Achievement(
        id: 'level_20',
        nameEn: 'Master',
        nameTr: 'Usta',
        descriptionEn: 'Reach level 20',
        descriptionTr: '20. seviyeye ulaş',
        emoji: '👑',
        requiredLevel: 20,
        type: AchievementType.level,
      ),
      Achievement(
        id: '100_questions',
        nameEn: 'Centurion',
        nameTr: 'Yüzbaşı',
        descriptionEn: 'Answer 100 questions',
        descriptionTr: '100 soru cevapla',
        emoji: '💯',
        requiredQuestions: 100,
        type: AchievementType.questions,
      ),
      Achievement(
        id: 'perfect_10',
        nameEn: 'Perfect Score',
        nameTr: 'Mükemmel Skor',
        descriptionEn: 'Get 10 correct answers in a row',
        descriptionTr: 'Arka arkaya 10 doğru cevap',
        emoji: '🔥',
        requiredCorrectAnswers: 10,
        type: AchievementType.streak,
      ),
      Achievement(
        id: '90_accuracy',
        nameEn: 'Precision Master',
        nameTr: 'Hassasiyet Ustası',
        descriptionEn: 'Achieve 90% accuracy',
        descriptionTr: '%90 doğruluk elde et',
        emoji: '🎯',
        type: AchievementType.accuracy,
      ),
      Achievement(
        id: 'first_gold',
        nameEn: 'Golden Start',
        nameTr: 'Altın Başlangıç',
        descriptionEn: 'Earn your first gold',
        descriptionTr: 'İlk altınını kazan',
        emoji: '🪙',
        type: AchievementType.level,
      ),
    ];
  }
}




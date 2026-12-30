
import '../models/photo_record.dart';

class PhotoService {
  static const List<PhotoRecord> sampleRecords = [
    PhotoRecord(
      name: 'IMG_2041.jpg',
      type: 'Exact Match',
      photoCount: 3,
      size: 9.6,
    ),
    PhotoRecord(
      name: 'Screenshot_0612',
      type: 'Exact Match',
      photoCount: 2,
      size: 1.1,
    ),
    PhotoRecord(
      name: 'IMG_1877.jpg',
      type: 'Similar',
      photoCount: 4,
      size: 12.4,
    ),
  ];

  static double get totalSize {
    return sampleRecords.fold(0, (sum, item) => sum + item.size);
  }

  static int get totalPhotos {
    return sampleRecords.fold(0, (sum, item) => sum + item.photoCount);
  }
}

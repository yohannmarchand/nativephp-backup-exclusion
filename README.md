# NativePHP Backup Exclusion

Leave a folder of a [NativePHP Mobile](https://nativephp.com) v4 app's storage out of iCloud and computer backups, on iOS (17+): for files the app can download again. On Android it does nothing, so the app still builds.

## Installation

```bash
composer config repositories.nativephp-backup-exclusion vcs https://github.com/yohannmarchand/nativephp-backup-exclusion
composer require yohannmarchand/nativephp-backup-exclusion
php artisan native:plugin:register yohannmarchand/nativephp-backup-exclusion
php artisan native:plugin:list
```

Then rebuild the app with `php artisan native:run`.

## Use

```php
use Illuminate\Support\Facades\File;
use YohannMarchand\NativephpBackupExclusion\BackupExclusion;

$path = storage_path('app/public/covers');
File::ensureDirectoryExists($path);

BackupExclusion::exclude($path); // true once the mark is read back from the disk
```

- The path is absolute, exists and is inside `storage_path()`; anything else answers `false`.
- A folder takes its content with it.
- The mark goes with the item: set it again after the item has been created again. Setting it twice is harmless.
- It answers `false` on Android, and off a device.

## License

MIT

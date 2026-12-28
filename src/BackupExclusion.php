<?php

namespace YohannMarchand\NativephpBackupExclusion;

class BackupExclusion
{
    /**
     * Mark a folder or a file of the app's storage so that iCloud and computer backups leave it out. A folder takes its
     * content with it. The mark goes with the item: set it again once the item has been created again.
     *
     * @param  string  $path  An absolute path inside `storage_path()`, which exists.
     * @return bool Whether the mark was read back from the disk. Always false off iOS.
     */
    public static function exclude(string $path): bool
    {
        if (! function_exists('nativephp_call')) {
            return false;
        }

        $answer = nativephp_call('BackupExclusion.Exclude', json_encode(['path' => $path], JSON_THROW_ON_ERROR));

        return (json_decode((string) $answer, true)['excluded'] ?? false) === true;
    }
}

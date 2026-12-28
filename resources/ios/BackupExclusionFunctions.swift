import Foundation

enum BackupExclusionFunctions {
    /// Excludes the item at `path` from backups, and answers `excluded` as read back from the disk. Only items inside
    /// Laravel's storage are accepted.
    class Exclude: BridgeFunction {
        func execute(parameters: [String: Any]) throws -> [String: Any] {
            guard let path = parameters["path"] as? String, !path.isEmpty else {
                throw BridgeError.invalidParameters("path is required")
            }

            guard let storage = getenv("LARAVEL_STORAGE_PATH").map({ String(cString: $0) }), !storage.isEmpty else {
                throw BridgeError.executionFailed("LARAVEL_STORAGE_PATH is not set")
            }

            // Both resolved, so that neither ".." nor a link leads out of the storage.
            var url = URL(fileURLWithPath: path).resolvingSymlinksInPath()
            let root = URL(fileURLWithPath: storage).resolvingSymlinksInPath().path

            guard url.path.hasPrefix(root + "/") else {
                throw BridgeError.permissionDenied("path is outside the storage")
            }

            var values = URLResourceValues()
            values.isExcludedFromBackup = true
            try url.setResourceValues(values)

            // A new URL, which has no cached value.
            let written = try URL(fileURLWithPath: url.path).resourceValues(forKeys: [.isExcludedFromBackupKey])

            return ["excluded": written.isExcludedFromBackup == true]
        }
    }
}

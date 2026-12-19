// Constantes et types partagés entre l'export et l'import de backups
import { join } from 'node:path'

export const EXPORT_BASE_DIR = join(process.cwd(), 'temp/exports')

export interface EffectiveBackupDir {
	// Chemin utilisé par le serveur (chemin conteneur en mode managé)
	dir: string | null
	// true si le répertoire est imposé par l'environnement (docker) et non configurable par l'utilisateur
	managed: boolean
	// Chemin côté hôte docker, pour affichage uniquement
	hostDir: string | null
}

interface UserBackupConfig {
	backupDir?: string
}

// Résout le répertoire de backup effectif. En mode docker (BACKUP_DIR défini),
// le répertoire est imposé par l'environnement — identique pour tous les utilisateurs
// et non configurable. Sinon il provient des metadata de l'utilisateur (desktop/dev).
export const resolveBackupDir = (metadata: Record<string, unknown> | null): EffectiveBackupDir => {
	const managedDir = process.env.BACKUP_DIR
	if (managedDir) {
		return {
			dir: managedDir,
			managed: true,
			hostDir: process.env.BACKUP_HOST_DIR || null,
		}
	}

	const backupConfig = (metadata?.backupConfig as UserBackupConfig | undefined) ?? {}
	return {
		dir: backupConfig.backupDir ?? null,
		managed: false,
		hostDir: null,
	}
}

export const VERSION_MANIFEST = '1.1.9'
export const versionToInt = (version: string): number => {
    const parts = version.split('.').map(p => parseInt(p, 10))
    return (parts[0] || 0) * 100 + (parts[1] || 0) * 10 + (parts[2] || 0)
}

export interface ExportManifest {
    id: string
    createdAt: string
    dataFile: string
    uploads: string[]
    metadata: {
        version: string
        totalFiles: number
        totalSize: number
        dataStats: {
            accounts: number
            tagGroups: number
            tags: number
            trades: number
            dayTags: number
            configSymbols: number
            dailyNotes: number
            plugins: number
        }
    }
}

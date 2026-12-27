//
//  GitHubClientApp.swift
//  GitHubClient
//
//  Created by コウスケ on 2026/08/11.
//

import SwiftUI

@main
struct GitHubClientApp: App {
    var body: some Scene {
        WindowGroup {
            RepoListView(
                store: ReposStore(
                    apiClient: RepoAPIClient()
                )
            )
        }
    }
}

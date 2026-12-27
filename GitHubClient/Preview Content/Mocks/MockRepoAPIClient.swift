//
//  MockRepoAPIClient.swift
//  GitHubClient
//
//  Created by コウスケ on 2026/12/27.
//

import Foundation

struct MockRepoAPIClient: RepositoryHandling {
    var getRepos: @Sendable () async throws -> [Repo]
    
    func getRepos() async throws -> [Repo] {
        try await getRepos()
    }
}    

//
//  CustomURLSession.swift
//  MyProductsList
//
//  Created by Яков Демиденко on 12/16/25.
//

import Foundation

class InsecureCertificateDelegate: NSObject, URLSessionDelegate {
    func urlSession(_ session: URLSession,
                    didReceive challenge: URLAuthenticationChallenge,
                    completionHandler: @escaping (URLSession.AuthChallengeDisposition, URLCredential?) -> Void) {
        
        guard challenge.protectionSpace.authenticationMethod == NSURLAuthenticationMethodServerTrust,
              let serverTrust = challenge.protectionSpace.serverTrust else {
            completionHandler(.performDefaultHandling, nil)
            return
        }
        var trustError: CFError?
        
        let isTrusted = SecTrustEvaluateWithError(serverTrust, &trustError)
        
        if !isTrusted || trustError != nil {
            completionHandler(.useCredential, URLCredential(trust: serverTrust))
            print("WARNING: Forced Trust established for untrusted certificate chain.")
            return
        }
        completionHandler(.useCredential, URLCredential(trust: serverTrust))
    }
}
